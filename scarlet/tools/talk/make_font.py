#!/usr/bin/env python3
"""대사 글꼴(talk.ttf)과 글자 폭 표(advance.json)를 만든다. 손으로 한 번 돌린 도구다: 글꼴을 바꿀 때만 다시 쓴다.

    python3 -m venv <빈 폴더> && <빈 폴더>/bin/pip install fonttools freetype-py
    <빈 폴더>/bin/python tools/talk/make_font.py <NotoSansKR 600.ttf>

원본은 Noto Sans KR SemiBold(SIL Open Font License 1.1: OFL.txt). 남기는 글자: 한글 2350자(KS X 1001) · 낱자 · ASCII · 문장 부호.
힌트와 짜임 표는 뺀다(게임이 읽지 않는다). 폭은 게임과 같은 FreeType 설정(FT_LOAD_NO_BITMAP | FT_LOAD_BITMAP_METRICS_ONLY)으로 잰 px 수:
게임은 글자의 폭을 그 크기의 정수 px 로 쓴다. 글자를 가운데에 놓으려면(build_dialogue.py) 같은 폭이 있어야 한다.
낫표(「 」 『 』)는 빈 반쪽을 뺀 반 칸으로 고친다(halve).
"""
import json
import sys
from pathlib import Path

import freetype
from fontTools import subset
from fontTools.ttLib import TTFont

HERE = Path(__file__).resolve().parent
SIZES = (80, 92)                # 글자 크기 × 선명도 (build_dialogue.py LINE_SIZE · NAME_SIZE × OVER)
LOAD = 0x400008


def halve(path):
    """낫표는 온 칸을 쓰지만 그림은 반쪽에만 있다(「 는 오른쪽, 」 는 왼쪽). 그대로 두면 「영원」한 이 두 낱말로 보인다: 빈 반쪽을 뺀다"""
    f = TTFont(path)
    g, h, cmap, half = f['glyf'], f['hmtx'], f.getBestCmap(), f['head'].unitsPerEm // 2
    for c in '「」『』':
        n = cmap[ord(c)]
        x, (w, lsb) = g[n], h[n]
        assert w == 2 * half and (x.xMin >= half if c in '「『' else x.xMax <= half), (c, w, x.xMin, x.xMax)
        if c in '「『':
            x.coordinates.translate((-half, 0))
            x.recalcBounds(g)
            lsb -= half
        h[n] = (half, lsb)
    f.save(path)


def main(src):
    want = [ord(bytes((a, b)).decode('euc_kr')) for a in range(0xB0, 0xC9) for b in range(0xA1, 0xFF)]
    want += list(range(0x20, 0x7F)) + list(range(0x3131, 0x3164)) + [ord(c) for c in '·‘’“”…–—〈〉《》「」『』【】、。！？～×÷°※♪♥♡★☆○●◎◇◆□■△▲▽▼→←↑↓']
    o = subset.Options()
    o.layout_features, o.hinting, o.notdef_outline, o.name_IDs = [], False, True, [0, 1, 2, 3, 4, 5, 6, 13, 14]
    o.drop_tables += ['GSUB', 'GPOS', 'GDEF', 'STAT', 'kern', 'vhea', 'vmtx', 'VORG', 'BASE', 'DSIG', 'meta']
    f = subset.load_font(src, o)
    s = subset.Subsetter(o)
    s.populate(unicodes=want)
    s.subset(f)
    out = HERE / 'talk.ttf'
    subset.save_font(f, str(out), o)
    halve(str(out))
    cps = sorted(TTFont(str(out)).getBestCmap())
    missing = [chr(c) for c in want if c not in set(cps)]
    assert not missing, missing
    table = {}
    for px in SIZES:
        face = freetype.Face(str(out))
        face.set_pixel_sizes(0, px)
        adv = {}
        for c in cps:
            face.load_char(chr(c), LOAD)
            a = face.glyph.advance.x / 64
            assert a == int(a), (px, chr(c), a)
            adv[c] = int(a)
        syllables = {adv[c] for c in cps if 0xAC00 <= c <= 0xD7A3}
        assert len(syllables) == 1, syllables
        table[str(px)] = {'가': syllables.pop(), **{chr(c): a for c, a in adv.items() if not 0xAC00 <= c <= 0xD7A3}}
    table['syllables'] = ''.join(chr(c) for c in cps if 0xAC00 <= c <= 0xD7A3)
    (HERE / 'advance.json').write_text(json.dumps(table, ensure_ascii=False, indent=0) + '\n', encoding='utf-8')
    print(len(cps), 'characters', out.stat().st_size, 'bytes')


if __name__ == '__main__':
    main(sys.argv[1])
