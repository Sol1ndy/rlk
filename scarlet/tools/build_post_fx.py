#!/usr/bin/env python3
"""build_post_fx.py: 화면 전체에 거는 효과(게임의 post effect)를 리소스팩에 쓴다.

    python3 tools/build_post_fx.py --check [--datapack <팩 루트>]              데이터팩이 거는 이름이 모두 있나 본다(regen_all.sh 가 부른다)
    python3 tools/build_post_fx.py --resourcepack <리소스팩> [--datapack <팩 루트>]

데이터팩은 `/posteffect add <플레이어> rlk:<이름>` 으로 걸고 `/posteffect remove <플레이어> rlk:<이름>` 으로 뺀다. 여러 개를 함께 걸 수 있고,
건 차례로 그려진다. HUD · 자막 · 제목 줄의 덮개는 그 위에 그려진다. 걸린 목록은 서버의 플레이어 데이터에 남는다(다시 접속해도 이어진다): 거는 쪽이
끝에서 이름으로 빼고, 끊기는 길(연출의 끝 · 취소 · 건너뛰기 · 사망 · 재접속 · 리셋 · 제거)은 view/post/clear 가 모두 끈다.

효과 하나 = tools/post_fx/<이름>.fsh 하나 + tools/post_fx/*.py 어느 파일에든 있는 EFFECTS 의 한 항목:

    EFFECTS = {'cs1_petal': dict(depth=True, clock=40, tex={'Petal': 'petal'}, note='무엇에 쓰나')}
    TEXTURES = {'petal': paint_petal}                    인자 없이 부르면 PIL 그림을 주는 함수, 또는 그 폴더에 있는 .png 의 이름
    FILES = {'font/phase.json': phase_font}              효과와 짝이 되는 다른 파일(글꼴과 그 그림): assets/rlk/ 아래의 경로와, 글이나 PIL 그림을 주는 함수

  depth  True 면 DepthSampler. 깊이는 거꾸로다: 먼 곳(하늘)이 0, 거리 z ≈ 0.05 / 깊이 (칸)
  clock  수를 주면 시계가 붙는다: rlk_t() = 이 효과가 걸린 뒤 지난 틱(소수까지). 그 수의 틱보다 오래 그려지지 않다가 다시 그려지면 0부터 센다.
         시계는 클라이언트의 것이라 서버가 느려도 1초에 20틱을 간다
  catch  한 프레임에 시계가 나아가는 틱의 한도(기본 3): 화면이 멎었다 풀리면 짧은 효과는 멎은 자리에서 이어진다. 장면의 틱에 맞춰야 하는 효과는 크게 준다
  tex    {샘플러: 그림 이름}: sampler2D <샘플러>Sampler, 그림은 assets/rlk/textures/effect/<그림 이름>.png
  pre    본 패스 앞에 도는 패스들(흐린 그림 따위): [dict(frag='<이름>', out='<자리>', size=(가로, 세로) 또는 None, more={샘플러: 자리})]
         keep='<자리>' 를 더하면 그 패스가 그린 것을 다음 프레임까지 그 자리에 남긴다: 그 패스와 뒤의 패스가 more 로 읽으면 지난 프레임의 그림이다(얼린 그림).
         처음 걸린 프레임의 그 자리에는 무엇이 있을지 모르므로, 쓰는 쪽이 시계를 보고 그 프레임 전에 한 번은 그려 둔다
  more   {샘플러: 자리}: pre 가 그려 둔 자리를 본 패스에서 읽는다
  head   이 효과의 .fsh 앞에 놓을 GLSL 을 주는 함수: 표나 함수를 두 효과가 함께 쓸 때
  define {이름: 값}: 이 효과의 모든 패스 앞에 `#define` 으로 놓을 값. pre 의 셰이더도 이 효과만의 것이 된다(rlk:post/<효과>_<frag>); 그 값을 쓰지 않는
         pre 에는 common=True 를 적어 셰이더 하나를 여러 효과가 함께 쓴다(그 효과들은 depth · clock 이 같아야 한다)
  src    .fsh 의 이름이 효과의 이름과 다를 때. define 과 함께 쓰면 글 하나로 상수만 다른 효과를 여럿 만든다(장면의 렌즈 lens_*)

본 패스가 쓰는 알파는 버리고 지금 화면의 알파를 그대로 남긴다(생성기가 main() 을 감싼다): 알파는 퍼펙트 닷지가 플레이어의 몸을 알아보는 표시라서
(tools/scarlet_item.fsh, tools/post_fx/pdodge.fsh) 앞서 그려진 효과가 지우면 안 된다.

변형: .fsh 에 `#define` 몇 줄과 `//@use <다른 .fsh 의 이름>` 한 줄만 적으면 그 자리에 그 파일의 글이 들어간다(부딪힘 빛 clash 의 여러 크기).

.fsh 에는 상수 · 함수 · void main() 만 적는다. 머리(버전, #include, 샘플러와 그 크기, texCoord, fragColor, rlk_t)는 이 생성기가 붙인다: 크기 묶음
(SamplerInfo)의 차례가 입력의 차례와 어긋나면 값이 조용히 뒤섞이기 때문이다. 쓸 수 있는 것: InSampler(지금 화면) · <샘플러>Sampler · OutSize · InSize ·
<샘플러>Size · texCoord(왼쪽 아래 0,0) · GameTime · ScreenSize · CameraBlockPos(카메라가 있는 블록), 그리고 tools/post_fx/fx.glsl 의 rlk_hash · rlk_noise · rlk_luma · rlk_screen.
처음 거는 순간에 셰이더를 만들어 잠깐 끊기므로, 때가 중요한 효과는 화면이 가려져 있는 동안 한 번 걸었다 뺀다.
"""
import argparse
import importlib.util
import json
import os
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE / 'post_fx'
VERTEX = 'minecraft:core/screenquad'
HEAD = ['#version 330', '#extension GL_ARB_separate_shader_objects : require', '', '#include <minecraft:globals.glsl>', '#include <rlk:fx.glsl>', '']
NAME = re.compile(r'[a-z0-9_]+')
CALL = re.compile(r'\bposteffect (?:add|remove) \S+ ([^\s"\']+)')


def load():
    """({이름: 항목}, {그림 이름: 그리는 함수나 파일}, {다른 파일의 경로: 만드는 함수}): tools/post_fx/*.py 를 모두 읽는다"""
    effects, textures, files = {}, {}, {}
    for p in sorted(SRC.glob('*.py')):
        spec = importlib.util.spec_from_file_location(f'post_fx_{p.stem}', p)
        m = importlib.util.module_from_spec(spec)
        try:
            spec.loader.exec_module(m)
        except Exception as e:          # 시험(RLK_DRAFT=1)은 읽히지 않는 파일 없이 이어 간다
            if not os.environ.get('RLK_DRAFT'):
                raise
            print(f'note: tools/post_fx/{p.name} does not load: {e!r}', file=sys.stderr)
            continue
        for table, own in ((effects, getattr(m, 'EFFECTS', {})), (textures, getattr(m, 'TEXTURES', {})), (files, getattr(m, 'FILES', {}))):
            assert not set(table) & set(own), f'{p.name}: 이름이 겹친다: {sorted(set(table) & set(own))}'
            table.update(own)
    for n, e in effects.items():
        assert NAME.fullmatch(n), n
        assert (SRC / f"{e.get('src', n)}.fsh").is_file(), f"{n}: tools/post_fx/{e.get('src', n)}.fsh 가 없다"
        assert set(e) <= {'src', 'define', 'depth', 'clock', 'catch', 'tex', 'pre', 'more', 'head', 'note'}, (n, sorted(e))
        assert set(e.get('tex', {}).values()) <= set(textures), f'{n}: TEXTURES 에 없는 그림'
    return effects, textures, files


def inputs_of(e, more):
    """[(샘플러, JSON 의 입력)]: 이 차례가 SamplerInfo 의 차례다"""
    out = [('In', {'target': 'minecraft:main', 'bilinear': True})]
    if e.get('depth'):
        out.append(('Depth', {'target': 'minecraft:main', 'use_depth_buffer': True}))
    if e.get('clock'):
        out.append(('Clock', {'target': 'clock_new'}))
    out += [(s, {'location': f'rlk:{t}', 'bilinear': True}) for s, t in e.get('tex', {}).items()]
    return out + [(s, {'target': t, 'bilinear': True}) for s, t in more.items()]


def shader(name, inputs, head='', last=False):
    """셰이더 하나의 글: 머리 + head + tools/post_fx/<이름>.fsh. last = 화면에 쓰는 본 패스: 화면의 알파를 그대로 남긴다"""
    s = [f'uniform sampler2D {k}Sampler;' for k, _ in inputs]
    s += ['', 'layout(std140) uniform SamplerInfo {', '    vec2 OutSize;', *[f'    vec2 {k}Size;' for k, _ in inputs], '};', '',
          'layout(location = 0) in vec2 texCoord;', '', 'layout(location = 0) out vec4 fragColor;', '']
    if any(k == 'Clock' for k, _ in inputs):
        s += ['// the age of the effect in ticks (post/clock.fsh keeps it)', 'float rlk_t() { return rlk_dec(texelFetch(ClockSampler, ivec2(0, 0), 0)); }', '']
    body = (SRC / f'{name}.fsh').read_text(encoding='utf-8')
    body = re.sub(r'^//@use (\w+)$', lambda m: (SRC / f'{m[1]}.fsh').read_text(encoding='utf-8'), body, flags=re.M)      # 같은 효과의 변형: 앞의 #define 만 다르다
    assert '#version' not in body and '#include' not in body and 'SamplerInfo' not in body, f'{name}.fsh: 머리는 생성기가 붙인다'
    if last:
        head += '#define main rlk_main\n'
        body = body.rstrip('\n') + '\n\n#undef main\nvoid main() { rlk_main(); fragColor.a = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).a; }'
    return '\n'.join([*HEAD, *s]) + head + body.rstrip('\n') + '\n'


def blit(a, b):
    return {'vertex_shader': VERTEX, 'fragment_shader': 'minecraft:post/blit', 'inputs': [{'sampler_name': 'In', 'target': a}], 'output': b,
            'uniforms': {'BlitConfig': [{'name': 'ColorModulate', 'type': 'vec4', 'value': [1.0, 1.0, 1.0, 1.0]}]}}


def chain(name, e, sizes):
    """({셰이더 이름: 글}, post_effect JSON)"""
    targets, passes, shaders = {'swap': {}}, [], {}
    defs, more_head = e.get('define', {}), e['head']() if 'head' in e else ''
    head = ''.join(f'#define {k} {v}\n' for k, v in defs.items()) + more_head
    if e.get('clock'):
        targets['clock'] = {'width': 2, 'height': 1, 'persistent': True}
        targets['clock_new'] = {'width': 2, 'height': 1}
        passes += [{'vertex_shader': VERTEX, 'fragment_shader': 'rlk:post/clock', 'inputs': [{'sampler_name': 'Prev', 'target': 'clock'}], 'output': 'clock_new',
                    'uniforms': {'ClockConfig': [{'name': n, 'type': 'float', 'value': float(v)} for n, v in (('Restart', e['clock']), ('Catch', e.get('catch', 3)))]}}, blit('clock_new', 'clock')]
    steps = [(p['frag'], more_head if p.get('common') else head, p['frag'] if p.get('common') or not defs or p['frag'].startswith(name) else f"{name}_{p['frag']}", p.get('more', {}), p['out'], p.get('size'), p.get('keep'))
             for p in e.get('pre', [])]
    for src, top, frag, more, out, size, keep in [*steps, (e.get('src', name), head, name, e.get('more', {}), 'swap', None, None)]:
        if keep:
            targets.setdefault(keep, {**(dict(zip(('width', 'height'), size)) if size else {}), 'persistent': True})
        assert NAME.fullmatch(frag) and set(more.values()) <= set(targets), (name, frag, more)
        targets.setdefault(out, dict(zip(('width', 'height'), size)) if size else {})
        inp = inputs_of(e, more)
        shaders[frag] = shader(src, inp, top, out == 'swap')
        passes.append({'vertex_shader': VERTEX, 'fragment_shader': f'rlk:post/{frag}', 'output': out, 'inputs': [
            {'sampler_name': k, **v, **(dict(zip(('width', 'height'), sizes[v['location'][4:]])) if 'location' in v else {})} for k, v in inp]})
        if keep:
            passes.append(blit(out, keep))
    return shaders, {'targets': targets, 'passes': [*passes, blit('swap', 'minecraft:main')]}


def used(datapack):
    """{데이터팩이 거는 이름: 파일 하나}"""
    out = {}
    for p in sorted((datapack / 'data').rglob('*.mcfunction')):
        for line in p.read_text(encoding='utf-8').split('\n'):
            if 'posteffect ' in line and not line.lstrip().startswith('#'):
                out.update({m[1]: str(p.relative_to(datapack)) for m in CALL.finditer(line)})
    return out


def check(datapack, effects):
    calls = used(datapack)
    bad = [f'{n} ← {f}' for n, f in calls.items() if not (n.startswith('rlk:') and n[4:] in effects)]
    assert not bad, '없는 화면 효과를 건다:\n  ' + '\n  '.join(bad)
    idle = sorted(set(effects) - {n[4:] for n in calls})
    print(f'화면 효과 {len(effects)}개, 데이터팩이 거는 것 {len(calls)}개' + (f', 아무도 걸지 않는 것: {", ".join(idle)}' if idle else ''))


WRITTEN = set()                        # 이번에 쓴 파일(build 가 예전 효과의 것을 지울 때 본다)


def write(p, data):
    WRITTEN.add(p)
    p.parent.mkdir(parents=True, exist_ok=True)
    data = data if isinstance(data, bytes) else data.encode('utf-8')
    if p.is_file() and p.read_bytes() == data:
        return
    p.write_bytes(data)


def outline(rp):
    """게임이 빛나는 몸(Glowing)에 두르는 윤곽선 minecraft:entity_outline 을 빛의 선으로 바꾼다: tools/post_fx/outline_blur.glsl(가로 · 세로), outline_rim.glsl"""
    def frag(name, inputs, *more):
        text = '\n'.join([*HEAD[:3], *[f'uniform sampler2D {k}Sampler;' for k in inputs], '', 'layout(std140) uniform SamplerInfo {', '    vec2 OutSize;',
                          *[f'    vec2 {k}Size;' for k in inputs], '};', '', *more, 'layout(location = 0) in vec2 texCoord;', '', 'layout(location = 0) out vec4 fragColor;', '', ''])
        write(rp / f'assets/rlk/shaders/post/{name}.fsh', text + (SRC / f'{name}.glsl').read_text(encoding='utf-8'))
    frag('outline_blur', ['In'], 'layout(std140) uniform BlurConfig {', '    vec2 BlurDir;', '    float Radius;', '};', '')
    frag('outline_rim', ['In', 'Soft'])
    body = 'minecraft:entity_outline'

    def blur(a, b, way):
        return {'vertex_shader': VERTEX, 'fragment_shader': 'rlk:post/outline_blur', 'inputs': [{'sampler_name': 'In', 'target': a, 'bilinear': True}], 'output': b,
                'uniforms': {'BlurConfig': [{'name': 'BlurDir', 'type': 'vec2', 'value': way}, {'name': 'Radius', 'type': 'float', 'value': 2.0}]}}
    rim = {'vertex_shader': VERTEX, 'fragment_shader': 'rlk:post/outline_rim', 'output': 'swap',
           'inputs': [{'sampler_name': 'In', 'target': body}, {'sampler_name': 'Soft', 'target': 'soft', 'bilinear': True}]}
    js = {'targets': {'swap': {}, 'soft': {}}, 'passes': [blur(body, 'swap', [1.0, 0.0]), blur('swap', 'soft', [0.0, 1.0]), rim, blit('swap', body)]}
    write(rp / 'assets/minecraft/post_effect/entity_outline.json', json.dumps(js, indent=1) + '\n')


def build(rp, effects, textures, files):
    import io
    from PIL import Image
    a = rp / 'assets/rlk'
    sizes = {}
    for n in sorted({t for e in effects.values() for t in e.get('tex', {}).values()}):
        t = textures[n]
        im = (Image.open(SRC / t) if isinstance(t, str) else t()).convert('RGBA')
        b = io.BytesIO()
        im.save(b, 'PNG', optimize=True)
        write(a / f'textures/effect/{n}.png', b.getvalue())
        sizes[n] = im.size
    seen = {}
    for n, e in effects.items():
        shaders, js = chain(n, e, sizes)
        for k, text in shaders.items():
            assert seen.setdefault(k, text) == text, f'{n}: 셰이더 {k} 의 글이 다른 효과와 다르다'
            write(a / f'shaders/post/{k}.fsh', text)
        write(a / f'post_effect/{n}.json', json.dumps(js, indent=1) + '\n')
    if effects:
        write(a / 'shaders/include/fx.glsl', (SRC / 'fx.glsl').read_text(encoding='utf-8'))
    if any(e.get('clock') for e in effects.values()):
        write(a / 'shaders/post/clock.fsh', '\n'.join(HEAD) + (SRC / 'clock.glsl').read_text(encoding='utf-8'))
    outline(rp)
    for rel, make in files.items():
        x = make()
        if not isinstance(x, str):
            b = io.BytesIO()
            x.save(b, 'PNG', optimize=True)
            x = b.getvalue()
        write(a / rel, x)
    # 이 두 폴더에는 이 생성기의 것만 있다: 이제 만들지 않는 효과의 파일은 지운다
    old = [p for d in ('post_effect', 'shaders/post') for p in sorted((a / d).glob('*')) if p not in WRITTEN]
    for p in old:
        p.unlink()
    print(f'화면 효과 {len(effects)}개, 그림 {len(sizes)}장, 다른 파일 {len(files)}개 → {a}' + (f' (예전 것 {len(old)}개 지움: {", ".join(p.stem for p in old)})' if old else ''))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--datapack', type=Path, default=HERE.parent)
    ap.add_argument('--resourcepack', type=Path)
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    effects, textures, files = load()
    check(a.datapack, effects)
    if a.resourcepack:
        build(a.resourcepack, effects, textures, files)
    elif not a.check:
        ap.error('--resourcepack 이나 --check 가 있어야 한다')


if __name__ == '__main__':
    sys.dont_write_bytecode = True
    main()
