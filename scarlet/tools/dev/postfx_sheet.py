#!/usr/bin/env python3
"""postfx_sheet.py: 화면 효과(tools/build_post_fx.py) 하나를 게임 없이 한 장의 화면 그림 위에 틱별로 그려 본다.

    python3 tools/dev/postfx_sheet.py <효과> <화면.png> <나올 그림.jpg> <틱,틱,시작:끝:간격,…> [--depth <깊이.png>] [--cols N] [--w 폭]

셰이더 · 그림 · 앞 패스는 생성기가 리소스팩에 쓰는 것과 같은 글이다. 게임이 주는 것 가운데 GameTime · ScreenSize 만 흉내 낸다. --depth 는 깊이를 빨강 · 초록 · 파랑
24비트로 적은 그림(클라이언트에서 뜬 것)이고, 없으면 카메라 아래의 평평한 땅으로 친다. moderngl 과 Pillow · numpy 가 있어야 한다.
"""
import argparse
import re
import sys
from pathlib import Path

import moderngl
import numpy as np
from PIL import Image, ImageDraw

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
import build_post_fx as B  # noqa: E402

VS = '''#version 330
out vec2 texCoord; void main() { vec2 uv = vec2((gl_VertexID << 1) & 2, gl_VertexID & 2); gl_Position = vec4(uv * 2.0 - 1.0, 0, 1); texCoord = uv; }'''


def flat(text):
    """클라이언트의 셰이더 글 → moderngl 이 읽는 글: #include 를 펴고, 값 묶음을 낱개의 uniform 으로"""
    text = text.replace('#include <minecraft:globals.glsl>', 'uniform float GameTime;\nuniform vec2 ScreenSize;')
    text = text.replace('#include <rlk:fx.glsl>', (B.SRC / 'fx.glsl').read_text(encoding='utf-8'))
    text = re.sub(r'layout\(std140\) uniform \w+ \{(.*?)\};', lambda m: re.sub(r'(\w+ \w+);', r'uniform \1;', m[1]), text, flags=re.S)
    return re.sub(r'layout\(location = 0\) in', 'in', re.sub(r'^#extension.*$', '', text, flags=re.M))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    for x in ('name', 'frame', 'out', 'ticks'):
        ap.add_argument(x)
    ap.add_argument('--depth')
    ap.add_argument('--cols', type=int, default=4)
    ap.add_argument('--w', type=int, default=480)
    a = ap.parse_args()
    effects, textures, _ = B.load()
    e = effects[a.name]
    ctx = moderngl.create_standalone_context(backend='egl', require=330)
    im = Image.open(a.frame).convert('RGB')
    W, H = im.size

    def tex(arr, near=False, f4=False):
        t = ctx.texture((arr.shape[1], arr.shape[0]), arr.shape[2], arr.tobytes(), dtype='f4' if f4 else 'f1')
        t.filter = (moderngl.NEAREST,) * 2 if near else (moderngl.LINEAR,) * 2
        t.repeat_x = t.repeat_y = False
        return t
    if a.depth:
        q = np.asarray(Image.open(a.depth).convert('RGB').resize((W, H), Image.NEAREST)).astype('f8')
        dep = ((q[..., 0] * 65536 + q[..., 1] * 256 + q[..., 2]) / 16777215).astype('f4')
    else:
        y, x = np.mgrid[0:H, 0:W]
        ty, p = np.tan(np.radians(35)), np.radians(8)
        down = np.sin(p) - (1 - (y + .5) / H * 2) * ty * np.cos(p)
        dep = np.where(down > 1e-4, .05 * np.maximum(down, 1e-4) / 3.2, 0).astype('f4')
    src = {'minecraft:main': tex(np.asarray(im)[::-1].copy()), 'depth': tex(dep[::-1].copy()[..., None], near=True, f4=True)}
    src['clock_new'] = ctx.texture((2, 1), 4)
    src['clock_new'].filter = (moderngl.NEAREST,) * 2
    size = {}
    for n in set(e.get('tex', {}).values()):
        t = textures[n]
        g = (Image.open(B.SRC / t) if isinstance(t, str) else t()).convert('RGBA')
        size[n], src[n] = g.size, tex(np.asarray(g).copy())
    shaders, js = B.chain(a.name, e, size)
    prog, fbo = {}, {}
    for k, text in shaders.items():
        prog[k] = ctx.program(vertex_shader=VS, fragment_shader=flat(text))
    for n, t in js['targets'].items():
        if n not in ('clock', 'clock_new'):
            src[n] = ctx.texture((t.get('width', W), t.get('height', H)), 4)
            src[n].filter = (moderngl.LINEAR,) * 2
            src[n].repeat_x = src[n].repeat_y = False
            fbo[n] = ctx.framebuffer([src[n]])
    ticks = []
    for x in a.ticks.split(','):
        b = [float(v) for v in x.split(':')]
        ticks += list(np.arange(b[0], b[1] + 1e-6, b[2])) if len(b) == 3 else b
    h = round(a.w * H / W)
    sheet = Image.new('RGB', (a.cols * a.w, -(-len(ticks) // a.cols) * (h + 14)))
    for i, t in enumerate(ticks):
        n = int(t * 512 + .5)
        src['clock_new'].write(bytes([n >> 16 & 255, n >> 8 & 255, n & 255, 255] * 2))
        for step in js['passes']:
            k = step['fragment_shader'].split('/')[-1]
            if k not in prog:
                if k == 'blit' and step['output'] in fbo:                    # 다음 프레임까지 남기는 자리(keep): 여기서는 앞서 그린 틱의 그림이다
                    ctx.copy_framebuffer(fbo[step['output']], fbo[step['inputs'][0]['target']])
                continue
            p, f = prog[k], fbo[step['output']]
            f.use()
            for u, i_ in enumerate(step['inputs']):
                s = src['depth'] if i_.get('use_depth_buffer') else src[i_['location'][4:]] if 'location' in i_ else src[i_['target']]
                s.use(u)
                for name, v in ((f'{i_["sampler_name"]}Sampler', u), (f'{i_["sampler_name"]}Size', s.size)):
                    if name in p:
                        p[name].value = v
            for name, v in (('OutSize', f.size), ('ScreenSize', (W, H)), ('GameTime', (100 + t) / 24000)):
                if name in p:
                    p[name].value = v
            ctx.vertex_array(p, []).render(moderngl.TRIANGLES, 3)
        o = Image.frombytes('RGBA', (W, H), fbo['swap'].read(components=4)).transpose(Image.FLIP_TOP_BOTTOM).convert('RGB').resize((a.w, h), Image.LANCZOS)
        x, y = i % a.cols * a.w, i // a.cols * (h + 14)
        sheet.paste(o, (x, y + 14))
        ImageDraw.Draw(sheet).text((x + 4, y + 1), f't {t:g}', fill=(255, 255, 255))
    sheet.save(a.out, quality=88)
    print(a.out, sheet.size)


if __name__ == '__main__':
    main()
