#!/usr/bin/env python3
"""rp_trim.py: 리소스팩에서 이 데이터팩이 쓰지 않는 파일을 지운다.

    python3 tools/dev/rp_trim.py <풀어 둔 리소스팩> [--datapack <팩 루트>] [--dry]

`rp_release.sh` 가 생성기들 뒤, zip 으로 묶기 전에 부른다. 손으로 돌려도 된다. `--dry` 는 무엇을 지울지만 찍는다. 두 번째 실행은 아무것도
지우지 않는다. 표준 라이브러리만 쓰고 몇 초 걸린다.

무엇이 남나
  이름    데이터팩(함수 · JSON · 구조물 .nbt)에 적힌 id 와 이름이 같은 파일: 아이템 정의 · 글꼴 · 그림(마네킹의 스킨) · 모델 · 소리. 함수의 주석은 보지
          않는다. 그 함수가 불리는지는 따지지 않으므로 시험 함수만 쓰는 것도 남는다.
  매크로  id 의 일부를 매크로가 채우면(`rlk:player_motion/$(k)/head`) 그 함수를 부르는 곳을 거슬러 올라가 값을 모은다(Calls). 값을 다 알 수
          없으면 그 폴더를 통째로 남긴다. id 전체가 매크로인 것(`$(model)`)은 넘기는 쪽에 온전한 id 가 적혀 있으므로 위의 「이름」이 잡는다.
  바닐라  assets/minecraft 의 파일은 아래의 표대로 한다: VANILLA(남긴다) · VANILLA_DROP(지운다). 표에 없는 것이 있으면 멈춘다.
  딸린 것  아이템 정의 → 모델 → 부모 모델 → 그림(.mcmeta 도), 글꼴 → 글자 그림 · 다른 글꼴, 블록 상태(바닐라 덮어쓰기) → 모델,
          화면 효과(post_effect) → 셰이더, 셰이더(바닐라 덮어쓰기도) → #include 한 파일, 셰이더가 읽는 그림(textures/effect/).
나머지는 지우고, 그림 목록(assets/minecraft/atlases/*.json)에서 남는 모델이 쓰지 않는 항목을 뺀다(순서와 서식은 그대로).

멈추는 때(아무것도 바꾸지 않는다): 데이터팩이 부르는 것이나 남는 파일이 가리키는 것이 팩에 없다, 표에 없는 바닐라 덮어쓰기가 있다, 이 도구가
모르는 종류의 파일이나 모델이 있다.
"""
import argparse
import fnmatch
import gzip
import itertools
import json
import os
import re
import sys
from pathlib import Path

# 바닐라의 그림 · 글 · 셰이더를 덮어쓰는 파일(assets/minecraft/ 아래의 경로, 왜 남기나). 새로 덮어쓰면 여기에 까닭과 함께 적는다
VANILLA = [
    ('atlases/items.json', '아이템 그림의 목록(남는 모델이 쓰는 그림만 남긴다)'),
    ('shaders/core/text.[vf]sh', 'HUD 를 화면 구석으로 옮기고 관전자 메뉴의 글자를 지운다. 사망 화면을 고정하고 가상 마우스 포인터를 그린다'),
    ('shaders/core/item.[vf]sh', '홍련의 빛나는 몸: 램프의 그늘을 받지 않고, 흩어질 때 알갱이로 부서진다. 퍼펙트 닷지의 진홍. 사망 화면을 고정한다. 라이덴의 갑주에 옻과 금의 윤을 그린다'),
    ('shaders/core/gui.vsh', '스킨을 고르는 흰 방에서만 채팅에 남은 줄의 어두운 띠를 그리지 않는다'),
    ('shaders/core/position_tex_color.fsh', '사망 화면에서만 화면 구석의 어두운 테두리를 뺀다(가상 마우스 포인터가 구석에서 어두워지지 않게)'),
    ('lang/*.json', '비운 글: 탈것 안내(플레이어는 늘 좌석에 앉아 있다) · 관전자 메뉴(컷신의 카메라)'),
    ('sounds.json', '비운 소리 하나(block.stone.hit): 흰 방에서 누르고 있는 동안 클라이언트가 방벽을 두드리는 소리를 낸다(tools/build_skin_room.py)'),
    ('textures/gui/sprites/hud/*', '투명한 바닐라 HUD: 이 게임의 HUD 가 대신한다(heart/vehicle_* 는 타고 있는 좌석의 체력)'),
    ('textures/gui/sprites/spectator/*', '투명한 관전자 메뉴의 그림(컷신 중에 숫자 키를 누르면 뜬다)'),
    ('textures/environment/celestial/moon/new_moon.png', '투명한 그믐달: 전장의 하늘은 늘 그믐이고 달은 글리프 카드다(바닐라 그믐달은 하늘 꼭대기에 네모난 자국으로 보인다)'),
    ('textures/gui/sprites/boss_bar/white_*', '투명한 흰 보스바: 글자만 쓰고 막대는 글꼴 rlk:bossbar 가 그린다'),
    ('textures/misc/enchanted_glint_item.png*', '퍼펙트 패링 때 칼의 금빛 반짝임'),
    ('textures/misc/shadow.png*', '몸 아래의 그림자: 바닐라의 딱딱한 원 대신 발밑에서 가장자리로 옅어진다(tools/build_story_surf.py). 일심정토의 밝은 물에서 눈에 띈다'),
    ('post_effect/entity_outline.json', '빛나는 몸의 윤곽선: 바깥이 검어지는 바닐라의 줄 대신 빛의 선(tools/build_post_fx.py)'),
    ('textures/entity/zombie/husk.png', '투명한 허스크: 홍련의 몸과 도우미. 투명 효과만으로는 컷신의 관전자에게 반투명하게 보인다'),
    ('shaders/core/terrain.vsh', '억새가 바람에 흔들리고 눈앞에서 가라앉는다. 억새가 아닌 블록은 바닐라와 같다. (하늘의 카드 = 달 · 안개를 밤에 어두워지지 않게 하는 것은 text.vsh 의 갈래다)'),
    ('shaders/core/particle.fsh', '렌즈 바로 앞을 지나는 입자(꽃잎 · 재)가 점점이 사라진다. 나머지는 바닐라와 같다'),
    ('shaders/include/oit.glsl', '모드 소듐의 지형 셰이더가 읽는 바닐라 파일: 소듐에서도 눈앞의 억새가 사라지고 연못이 어둡게. 소듐이 없으면 바닐라와 같다'),
    ('blockstates/pink_petals.json', '분홍 꽃잎 블록 = 전장의 억새(은빛 · 붉은빛, 키 넷). 이 맵에 분홍 꽃잎은 없다'),
    ('blockstates/waxed_*_copper_grate.json', '구리 격자 둘 = 부딪히는 억새(경기장 방벽 고리의 맨 아랫단). 이 맵에 구리 격자는 없다'),
    ('blockstates/cherry_leaves.json', 'distance=6 · 7 만 전장의 벚꽃(연보라 · 진홍)이고 나머지는 바닐라와 같다'),
    ('blockstates/bamboo.json', 'stage=1 만 전장의 검은 장대와 그 잎(청록 · 검붉은빛)이고 나머지는 바닐라와 같다'),
    ('blockstates/podzol.json', 'snowy=true 만 전장의 밤 흙이고 나머지는 바닐라와 같다. 이 맵에 눈은 없다'),
    ('blockstates/purpur_pillar.json', '퍼퍼 기둥 = 전장의 비석 둘의 돌. 이 맵에 퍼퍼는 없다'),
    ('blockstates/light_blue_stained_glass.json', '하늘색 색유리 = 일심정토의 보이지 않는 바닥과 벽(카메라가 막히지 않는다). 이 맵에 다른 하늘색 색유리는 없다'),
    ('blockstates/verdant_froglight.json', '초록 개구리불 = 전장의 종이 등불. 이 맵에 다른 개구리불은 없다'),
    ('blockstates/blue_stained_glass.json', '파란 색유리 = 일심정토로 통하는 문 앞의 물(잔물결이 이는 얇은 막). 이 맵에 다른 파란 색유리는 없다 (아래 넷과 함께 tools/field_door_rp.py)'),
    ('blockstates/dark_prismarine.json', '짙은 프리즈머린 = 그 물 아래 웅덩이의 벽(그늘이 지지 않는 파랑). 이 맵에 다른 짙은 프리즈머린은 없다'),
    ('blockstates/prismarine_bricks.json', '프리즈머린 벽돌 = 물가의 바위가 물 아래로 이어지는 자리. 이 맵에 다른 프리즈머린 벽돌은 없다'),
    ('blockstates/mangrove_leaves.json', 'distance=6 만 문 둘레의 밤빛 잎이고 나머지는 바닐라와 같다'),
    ('blockstates/purpur_block.json', '퍼퍼 블록 = 문 뒤의 길에 선, 불이 꺼진 종이 등불. 이 맵에 퍼퍼는 없다'),
]
VANILLA_DROP = [
    ('textures/entity/zombie/husk_baby.png', '새끼 허스크는 나오지 않는다(소환이 모두 IsBaby:0b)'),
]
PLAIN = ('textures/', 'lang/')                      # 다른 파일을 가리키지 않는 종류
KINDS = {'items': '.json', 'models': '.json', 'font': '.json', 'textures': '.png', 'post_effect': '.json'}        # id 하나가 파일 하나인 종류
# id 앞에 오는 말 → 종류. 여기에 적힌 id 는 팩에 꼭 있어야 한다
CONTEXT = {'item_model': 'items', 'font': 'font', 'texture': 'textures', 'cape': 'textures', 'elytra': 'textures', 'sprite': 'textures',
           'sound': 'sounds', 'playsound': 'sounds'}
BEFORE = re.compile(r'\b(' + '|'.join(CONTEXT) + r')\W{1,8}$')
VAR = re.compile(r'\$\((\w+)\)')
TOKEN = re.compile(r'[^\s"\'{}\[\],;=]*\$\([^\s"\'{}\[\],;=]*')              # 매크로가 든 낱말 하나
BUILT = re.compile(r'(?:(?:[a-z0-9_.-]|\$\(\w+\))+:)?(?:[a-z0-9_./-]|\$\(\w+\))+')          # 그 가운데 id 꼴인 것
# 이름이 아니라 정해진 자리로 읽히는 그림(툴팁 · 그림 액자 · 갑옷 …). 이 팩에는 없다. 생기면 지우지 않고 멈춘다
BY_PLACE = r'(?:gui|painting|trims|mob_effect|map|entity|particle)/'


class Stop(Exception):
    pass


def walk(root):
    """root 아래의 파일마다 (경로, 크기)"""
    for d, _, names in os.walk(root):
        for n in names:
            p = os.path.join(d, n)
            yield os.path.relpath(p, root).replace(os.sep, '/'), os.path.getsize(p)


# ------------------------------------------------------------------ 매크로 인자의 값
class Bare(str):
    """SNBT 의 따옴표 없는 값(숫자 · 낱말 · 매크로)"""


BARE = re.compile(r'(?:\$\(\w+\)|[^\s,:;{}\[\]"\'])+')


def snbt(s, i=0):
    """SNBT 값 하나 → (값, 다음 자리)"""
    def skip(j):
        while s[j] in ' \t':
            j += 1
        return j
    i = skip(i)
    if s[i] in '{[':
        end, m = '}' if s[i] == '{' else ']', re.compile(r'\[[BIL];').match(s, i)
        out, i = ({} if end == '}' else []), skip(m.end() if m else i + 1)
        while s[i] != end:
            v, i = snbt(s, i)
            i = skip(i)
            if end == '}':
                if s[i] != ':':
                    raise ValueError('SNBT')
                out[str(v)], i = snbt(s, i + 1)
                i = skip(i)
            else:
                out.append(v)
            if s[i] == ',':
                i = skip(i + 1)
            elif s[i] != end:
                raise ValueError('SNBT')
        return out, i + 1
    if s[i] in '"\'':
        j = i + 1
        while s[j] != s[i]:
            j += 2 if s[j] == '\\' else 1
        return s[i + 1:j], j + 1
    m = BARE.match(s, i)
    if not m:
        raise ValueError('SNBT')
    return Bare(m[0]), m.end()


def segments(path):
    """NBT 경로를 마디로 나눈다. 목록의 자리 [..] 는 '[]', 거르는 {..} 는 버린다"""
    out = []
    for m in re.finditer(r'"([^"]*)"|(\{[^}]*\})|(\[[^\]]*\])|((?:\$\(\w+\)|[^.\[{"\s])+)', path):
        if m[3]:
            out.append('[]')
        elif not m[2]:
            out.append(m[1] if m[1] is not None else m[4])
    return out


def same(a, b):
    """두 마디(또는 저장소 id)가 같을 수 있나: 매크로가 든 것은 무엇이든 될 수 있다"""
    return a == b or '$(' in a or '$(' in b


class Calls:
    """매크로 함수의 인자가 받는 값. 부르는 곳의 {…} 와, `with storage` 면 그 자리에 쓰는 명령을 모두 읽는다. 다 알 수 없으면 None."""
    CALL = re.compile(r'\bfunction (#?[a-z0-9_.-]+:(?:[a-z0-9_./-]|\$\(\w+\))+)(?: *(\{)| with (storage) (\S+) ?(.*)| with (?:entity|block) )?')
    MODIFY = re.compile(r'data modify storage (\S+) (.+?) (set|merge|append|prepend|insert -?\d+) (value|from|string) (.*)')
    MERGE = re.compile(r'data merge storage (\S+) (\{.*)')
    STORE = re.compile(r'store (?:result|success) storage (\S+) (.+?) (?:byte|short|int|long|float|double) ')
    HIDDEN = re.compile(r'(?:^\$|\brun |\bfunction )\$\(')          # 명령이나 함수 이름이 통째로 매크로인 줄: 무엇을 하는지 알 수 없다

    def __init__(self, texts):
        self.calls, self.writes, self.hidden = [], [], False
        for fn, text in texts.items():
            for line in text.split('\n'):
                if 'function' not in line and 'storage' not in line and '$(' not in line:
                    continue
                self.hidden |= bool(self.HIDDEN.search(line))
                for m in self.CALL.finditer(line):
                    how = 'literal' if m[2] else 'storage' if m[3] else 'other' if ' with ' in m[0] else 'none'
                    if m[1][0] == '#' and how != 'none':
                        raise Stop(f'{fn}: 함수 태그를 인자와 함께 부른다({m[1]}): rp_trim.py 가 따라갈 수 없다')
                    self.calls.append((fn, m[1], how, line[m.start(2):] if m[2] else (m[4], segments(m[5] or ''))))
                for m in self.MODIFY.finditer(line):
                    self.writes.append((fn, m[1], segments(m[2]), m[3].split()[0], m[4], m[5]))
                for m in self.MERGE.finditer(line):
                    self.writes.append((fn, m[1], [], 'merge', 'value', m[2]))
                for m in self.STORE.finditer(line):
                    self.writes.append((fn, m[1], segments(m[2]), 'store', '', ''))

    def expand(self, fn, text, seen=frozenset()):
        """함수 fn 에 적힌 글 text 의 매크로를 값으로 바꾼 글들"""
        names = sorted(set(VAR.findall(text)))
        sets = [self.argument(fn, n, seen) for n in names]
        if None in sets or names and self.hidden:
            return None
        return {VAR.sub(lambda m: dict(zip(names, v))[m[1]], text) for v in itertools.product(*sets)}

    def argument(self, fn, name, seen):
        if (fn, name) in seen:
            return set()
        seen, out, called = seen | {(fn, name)}, set(), False
        for src, callee, how, arg in self.calls:
            if callee != fn and not ('$(' in callee and re.fullmatch(VAR.sub('.*', callee), fn)):
                continue
            if how == 'none':
                continue                            # 인자 없이 부르면 매크로 함수는 돌지 않는다
            called = True
            if how == 'other':
                return None
            if how == 'literal':
                try:
                    got = self.inside(src, snbt(arg)[0], [name], seen)
                except (ValueError, IndexError):
                    return None
            else:
                got = self.stored(arg[0], arg[1] + [name], seen)
            if got is None:
                return None
            out |= got
        return out if called else None

    def inside(self, fn, value, rest, seen):
        """값 안에서 경로 rest 의 글"""
        if not rest:
            return None if isinstance(value, (dict, list)) else self.expand(fn, str(value), seen)
        if isinstance(value, Bare) and '$(' in value:
            return None
        if isinstance(value, str):
            return set()
        out = set()
        for v in value if isinstance(value, list) else [v for k, v in value.items() if same(k, rest[0])]:
            got = self.inside(fn, v, rest[1:], seen)
            if got is None:
                return None
            out |= got
        return out

    def stored(self, sid, path, seen):
        """저장소 sid 의 path 에 들어갈 수 있는 글"""
        key = (sid, tuple(path))
        if key in seen:
            return set()
        seen, out = seen | {key}, set()
        for fn, s, where, op, kind, what in self.writes:
            n = len(where)
            if not same(s, sid) or n > len(path) or not all(map(same, where, path)):
                continue
            rest = path[n:]
            if op == 'store':
                if not rest:
                    return None
                continue
            if op in ('append', 'prepend', 'insert'):
                if not rest:
                    return None
                rest = rest[1:]
            if kind == 'value':
                try:
                    got = self.inside(fn, snbt(what)[0], rest, seen)
                except (ValueError, IndexError):
                    return None
            elif kind == 'from' and what.startswith('storage '):
                s2, _, p2 = what[8:].partition(' ')
                got = self.stored(s2, segments(p2) + rest, seen)
            else:
                return None
            if got is None:
                return None
            out |= got
        return out


# ------------------------------------------------------------------ 리소스팩
class Pack:
    def __init__(self, root):
        self.root = root / 'assets'
        self.files = {rel: size for rel, size in walk(self.root)}
        self.keep, self.missing, self.sprites = set(), [], set()
        self.namespaces = {f.split('/')[0] for f in self.files} - {'minecraft'}
        self.atlases = {f: json.loads(self.text(f)) for f in sorted(self.files) if f.startswith('minecraft/atlases/')}
        self.single, self.dirs = {}, [('item', 'item/'), ('block', 'block/')]           # 바닐라의 목록은 textures/{item,block}/ 를 통째로 읽는다
        for f, atlas in self.atlases.items():
            for s in atlas['sources']:
                kind = s['type'].split(':')[-1]
                if kind == 'single':
                    self.single[full(s.get('sprite', s['resource']))] = full(s['resource'])
                elif kind == 'directory':
                    self.dirs.append((s['source'], s['prefix']))
                else:
                    raise Stop(f'{f}: 모르는 종류의 항목 {s["type"]}')

    def text(self, rel):
        return (self.root / rel).read_text(encoding='utf-8')

    def add(self, rel, why):
        """파일 하나를 남긴다. 처음 남기는 것이면 True. 바닐라에만 있는 것은 세지 않는다"""
        if rel not in self.files:
            if not rel.startswith('minecraft/'):
                self.missing.append(f'{rel} ← {why}')
            return False
        new = rel not in self.keep
        self.keep.add(rel)
        if rel + '.mcmeta' in self.files:
            self.keep.add(rel + '.mcmeta')
        return new

    def need(self, kind, rid, why):
        """id 하나와 거기에 딸린 것을 남긴다"""
        ns, _, p = full(rid).partition(':')
        rel = f'{ns}/{kind}/{p}{KINDS[kind]}'
        if not self.add(rel, why) or kind == 'textures':
            return
        node = json.loads(self.text(rel))
        if kind == 'items':
            for m in models_of(node['model'], rel):
                self.need('models', m, rel)
        elif kind == 'models':
            if 'parent' in node:
                self.need('models', node['parent'], rel)
            for t in node.get('textures', {}).values():
                t = t['sprite'] if isinstance(t, dict) else t
                if t[0] != '#':
                    self.sprite(full(t), rel)
        elif kind == 'post_effect':
            for step in node['passes']:
                self.shader(step['vertex_shader'], '.vsh', rel)
                self.shader(step['fragment_shader'], '.fsh', rel)
                for i in step.get('inputs', []):
                    if 'location' in i:
                        ns2, q = full(i['location']).split(':')
                        self.need('textures', f'{ns2}:effect/{q}', rel)
        else:
            for p in node['providers']:
                self.provider(p, rel)

    def shader(self, sid, ext, why):
        """셰이더 하나와 그것이 #include 하는 파일"""
        ns, p = full(sid).split(':')
        self.source(f'{ns}/shaders/{p}{ext}', why)

    def source(self, rel, why):
        if self.add(rel, why):
            for ns, p in re.findall(r'^\s*#include <([a-z0-9_.-]+):([^>]+)>', self.text(rel), re.M):
                self.source(f'{ns}/shaders/include/{p}', rel)

    def blockstate(self, rel):
        """바닐라의 블록 상태를 덮어쓴 파일: 가리키는 모델을 모두 남긴다"""
        self.keep.add(rel)
        for m in re.findall(r'"model"\s*:\s*"([^"]+)"', self.text(rel)):
            self.need('models', m, rel)

    def sprite(self, sid, why):
        """모델의 그림: 목록의 항목이거나, 바닐라의 목록이 통째로 읽는 폴더의 그림"""
        self.sprites.add(sid)
        ns, p = sid.split(':')
        if sid in self.single:
            return self.need('textures', self.single[sid], why)
        for source, prefix in self.dirs:
            if p.startswith(prefix):
                return self.need('textures', f'{ns}:{source}/{p[len(prefix):]}', why)
        if ns != 'minecraft':
            self.missing.append(f'그림 목록의 항목 {sid} ← {why}')

    def provider(self, p, why):
        kind = p['type'].split(':')[-1]
        if kind == 'bitmap':
            ns, q = full(p['file']).split(':')
            self.add(f'{ns}/textures/{q}', why)
        elif kind == 'reference':
            self.need('font', p['id'], why)
        elif kind == 'ttf':
            ns, q = full(p['file']).split(':')
            self.add(f'{ns}/font/{q}', why)
        elif kind != 'space':
            raise Stop(f'{why}: 모르는 종류의 글자 {p["type"]}')

    def sounds(self, named, wanted):
        """소리: sounds.json 에서 데이터팩이 부르는 것만. 아무것도 없으면 파일도 지운다 → {파일: 새 내용}"""
        out = {}
        for ns in self.namespaces:
            rel = f'{ns}/sounds.json'
            events = json.loads(self.text(rel)) if rel in self.files else {}
            self.missing += [f'소리 {s} ← {why}' for s, why in wanted if s.startswith(ns + ':') and s.split(':')[1] not in events]
            left = {k: v for k, v in events.items() if f'{ns}:{k}' in named}
            for k, v in left.items():
                for s in v.get('sounds', []):
                    s = {'name': s} if isinstance(s, str) else s
                    if s.get('type') != 'event':
                        n2, q = full(s['name']).split(':')
                        self.add(f'{n2}/sounds/{q}.ogg', f'{rel} {k}')
            if left:
                self.keep.add(rel)
                if left != events:
                    out[rel] = left
        return out


def full(rid):
    return rid if ':' in rid else 'minecraft:' + rid


def models_of(node, why):
    """아이템 정의의 한 마디가 보일 수 있는 모델 모두"""
    kind = node['type'].split(':')[-1]
    if kind == 'model':
        return [node['model']]
    if kind == 'special' and not re.search(r'"(?!minecraft:)[a-z0-9_.-]+:', json.dumps(node['model'])):
        return [node['base']]
    sub = {'composite': lambda: node['models'], 'condition': lambda: [node['on_true'], node['on_false']],
           'select': lambda: [c['model'] for c in node['cases']], 'range_dispatch': lambda: [e['model'] for e in node['entries']],
           'empty': list, 'bundle/selected_item': list}.get(kind)
    if not sub:
        raise Stop(f'{why}: 모르는 종류의 아이템 모델 {node["type"]}')
    return [m for n in sub() + ([node['fallback']] if 'fallback' in node else []) for m in models_of(n, why)]


# ------------------------------------------------------------------ 데이터팩
def read_datapack(root):
    """({함수 id: 글(주석 줄 뺌)}, {다른 파일: 글})"""
    fns, rest = {}, {}
    for rel, _ in sorted(walk(root / 'data')):
        b = (root / 'data' / rel).read_bytes()
        if rel.endswith('.mcfunction'):
            ns, path = rel.split('/function/', 1)
            text = re.sub(r'\\\r?\n\s*', '', b.decode('utf-8'))           # 줄 끝의 \ 는 다음 줄과 잇는다
            fns[f'{ns}:{path[:-11]}'] = '\n'.join(x for x in text.split('\n') if not x.lstrip().startswith('#'))
        elif rel.endswith('.nbt'):
            rest[rel] = (gzip.decompress(b) if b[:2] == b'\x1f\x8b' else b).decode('latin-1')
        else:
            rest[rel] = b.decode('utf-8')
    if not fns:
        raise Stop(f'{root}: 데이터팩의 함수가 없다')
    return fns, rest


def roots(pack, fns, rest):
    """데이터팩이 부르는 것을 모두 남긴다 → (적힌 id 들, 꼭 있어야 하는 소리들, 매크로를 어떻게 읽었나)"""
    texts = {**fns, **rest}
    named, wanted, notes, calls = set(), [], set(), Calls(texts)
    ids = re.compile(rf'(?<![a-z0-9_.$/-])(?:{"|".join(map(re.escape, sorted(pack.namespaces)))}):[a-z0-9_./-]+(?![a-z0-9_./$-])')
    for src, text in texts.items():
        for m in ids.finditer(text):
            c = BEFORE.search(text, max(0, m.start() - 24), m.start())
            kind = CONTEXT[c[1]] if c else None
            if kind == 'sounds':
                wanted.append((m[0], src))
            elif c and c[1] == 'sprite':
                pack.sprite(m[0], src)
            elif kind:
                pack.need(kind, m[0], src)
            named.add(m[0])
    for rid in sorted(named):
        ns, p = rid.split(':')
        for kind, ext in KINDS.items():
            if f'{ns}/{kind}/{p}{ext}' in pack.files:
                pack.need(kind, rid, '이름')
        if rid in pack.single:
            pack.sprite(rid, '이름')
    for fn, text in fns.items():
        for line in text.split('\n'):
            if '$(' not in line or line.lstrip()[:1] != '$':
                continue
            for m in TOKEN.finditer(line):
                c = BEFORE.search(line, max(0, m.start() - 24), m.start())
                if not BUILT.fullmatch(m[0]) or line.endswith(('function ', 'storage '), 0, m.start()):
                    continue
                ns, colon, _ = m[0].partition(':')
                if not c and not (colon and ns in pack.namespaces):
                    continue                                    # 색 · 수 · 다른 인자
                kinds = [CONTEXT[c[1]]] if c else list(KINDS)
                if 'sounds' in kinds:
                    if VAR.fullmatch(m[0]) or ns not in pack.namespaces:
                        continue                                # 넘기는 쪽에 적힌 온전한 id 를 「이름」이 잡는다, 또는 바닐라의 소리
                    raise Stop(f'{fn}: 이 팩의 소리 id 를 매크로가 만든다({m[0]}): rp_trim.py 가 모른다')
                static = m[0].split('$(')[0]
                heads = [(k, f'{ns}/{k}/{static.partition(":")[2]}') for k in kinds] if colon and '$(' not in ns else []
                if not c and not any(f.startswith(h) for _, h in heads for f in pack.files):
                    continue                                    # 리소스팩에 그런 이름으로 시작하는 것이 없다: 다른 것의 id
                values = calls.expand(fn, m[0])
                if values:
                    for rid in sorted(values):
                        if full(rid).split(':')[0] in pack.namespaces:
                            for k in kinds:
                                if c or f'{full(rid).replace(":", f"/{k}/", 1)}{KINDS[k]}' in pack.files:
                                    pack.need(k, rid, fn)
                    notes.add(f'{m[0]}  {len(values)}개: ' + ', '.join(sorted(values)[:3]) + (' …' if len(values) > 3 else ''))
                elif VAR.fullmatch(m[0]):
                    notes.add(f'{m[0]}  온전한 id 를 받는다(넘기는 쪽에 적힌 것이 남는다)')
                elif not heads or static[-1] == ':':
                    raise Stop(f'{fn}: {m[0]} 이 무엇이 될지 알 수 없다. 앞부분이라도 적혀 있어야 폴더째 남길 수 있다')
                else:
                    n = 0
                    for k, h in heads:
                        for f in sorted(pack.files):
                            if f.startswith(h.rsplit('/', 1)[0] + '/') and f.endswith(KINDS[k]):
                                n += 1
                                pack.need(k, f'{ns}:{f[len(ns) + len(k) + 2:-len(KINDS[k])]}', fn)
                    notes.add(f'{m[0]}  값을 다 알 수 없어 폴더째 남긴다({n}개): {fn}')
    return named, wanted, notes


def vanilla(pack):
    """assets/minecraft 의 파일을 표대로 남긴다"""
    unknown = []
    for rel in sorted(f for f in pack.files if f.startswith('minecraft/')):
        p = rel[10:]
        if any(fnmatch.fnmatchcase(p, pat) for pat, _ in VANILLA):
            kind = p.split('/')[0]
            if kind in ('items', 'models', 'font', 'post_effect') and p.endswith('.json'):
                pack.need(kind, 'minecraft:' + p[len(kind) + 1:-5], '바닐라 덮어쓰기')
            elif kind == 'blockstates':
                pack.blockstate(rel)
            elif kind == 'shaders':
                pack.source(rel, '바닐라 덮어쓰기')
            elif p.startswith(PLAIN) or kind in ('atlases', 'sounds.json'):
                pack.keep.add(rel)
            else:
                unknown.append(rel)
        elif not any(fnmatch.fnmatchcase(p, pat) for pat, _ in VANILLA_DROP):
            unknown.append(rel)
    if unknown:
        raise Stop('바닐라를 덮어쓰는 파일인데 표에 없다(VANILLA 나 VANILLA_DROP 에 까닭과 함께 적는다):\n  ' + '\n  '.join(unknown[:20]))


def trimmed_atlases(pack):
    """{목록 파일: 새 글}: 남는 모델이 쓰는 항목만. 글의 서식은 생성기가 쓴 그대로여야 한다"""
    out = {}
    for f, atlas in pack.atlases.items():
        if f not in pack.keep:
            continue
        left = []
        for s in atlas['sources']:
            if 'source' in s:
                used = any(re.match(rf'[^/]+/textures/{re.escape(s["source"])}/', k) for k in pack.keep)
            else:
                used = full(s.get('sprite', s['resource'])) in pack.sprites
            if used:
                left.append(s)
        if len(left) == len(atlas['sources']):
            continue
        text = pack.text(f)
        for how in ({'indent': 2}, {'indent': 1}, {'separators': (',', ':')}, {}):
            for tail in ('\n', ''):
                if json.dumps(atlas, ensure_ascii=False, **how) + tail == text:
                    out[f] = json.dumps({**atlas, 'sources': left}, ensure_ascii=False, **how) + tail
        if f not in out:
            raise Stop(f'{f}: 서식을 알 수 없다(생성기는 들여쓰기 2칸으로 쓴다)')
    return out


def report(pack, gone):
    def row(name, files):
        k, g = [f for f in files if f not in gone], [f for f in files if f in gone]
        size = lambda fs: sum(pack.files[f] for f in fs) / 1024
        print(f'  {len(k):6d} {size(k):9.1f}   {len(g):6d} {size(g):9.1f}   {name}')

    def table(title, key):
        groups = {}
        for f in sorted(pack.files):
            groups.setdefault(key(f), []).append(f)
        print(f'  남김 파일  KB      지움 파일  KB     {title}')
        for k in sorted(groups):
            row(k, groups[k])

    def subject(f):
        """무엇의 파일인가: 종류(items · models/item · textures)를 뺀 첫 폴더. mboss 와 player_motion 은 한 단계 더"""
        ns, *q = f.split('/')
        if ns == 'minecraft' or len(q) == 1:
            return ns + '/' + q[0]
        q = q[2:] if q[:2] == ['models', 'item'] else q[1:]
        return ns + ' ' + ('/'.join(q[:2 if q[0] in ('mboss', 'player_motion') else 1]) if len(q) > 1 else '(폴더 밖)')
    table('assets/ 의 폴더', lambda f: '/'.join(f.split('/')[:2]))
    table('무엇의 것', subject)
    row('모두', list(pack.files))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('resourcepack', type=Path)
    ap.add_argument('--datapack', type=Path, default=Path(__file__).resolve().parents[2])
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    if not (a.resourcepack / 'assets').is_dir():
        raise Stop(f'{a.resourcepack}: 풀어 둔 리소스팩이 아니다(assets/ 가 없다)')
    if 'overlays' in json.loads((a.resourcepack / 'pack.mcmeta').read_text(encoding='utf-8')):
        raise Stop('pack.mcmeta 에 overlays 가 있다: rp_trim.py 가 모른다')
    pack = Pack(a.resourcepack)
    named, wanted, notes = roots(pack, *read_datapack(a.datapack))
    vanilla(pack)
    texts = {f: json.dumps(v, ensure_ascii=False, indent=2) + '\n' for f, v in pack.sounds(named, wanted).items()}
    if pack.missing:
        raise Stop(f'팩에 없는 것 {len(pack.missing)}개:\n  ' + '\n  '.join(sorted(set(pack.missing))[:40]))
    texts.update(trimmed_atlases(pack))
    gone = set(pack.files) - pack.keep
    strange = sorted(f for f in gone if not re.match(rf'minecraft/|[^/]+/(?:(?:items|models|font|sounds|atlases)/|textures/(?!{BY_PLACE})|sounds\.json$)', f))
    if strange:
        raise Stop('모르는 종류의 파일이라 지워도 되는지 알 수 없다:\n  ' + '\n  '.join(strange[:20]))
    print('매크로가 만드는 id')
    for n in sorted(notes):
        print('  ' + n)
    report(pack, gone)
    for f, atlas in pack.atlases.items():
        if f in texts:
            n = len(atlas['sources'])
            print(f'  {f}: 항목 {n} → {len(json.loads(texts[f])["sources"])}')
    if a.dry:
        return print('(--dry: 아무것도 바꾸지 않았다)')
    for f, text in texts.items():
        (pack.root / f).write_text(text, encoding='utf-8')
    for f in gone:
        (pack.root / f).unlink()
    for d, _, _ in os.walk(pack.root, topdown=False):
        if not os.listdir(d):
            os.rmdir(d)


if __name__ == '__main__':
    try:
        main()
    except Stop as e:
        sys.exit(f'rp_trim: {e}\n(아무것도 바꾸지 않았다)')
