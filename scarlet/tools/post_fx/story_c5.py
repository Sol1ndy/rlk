"""The screen effects of her words (scene c, 442 .. 952; tools/story/scene_c5.py): each of them paints the sky and the water of 일심정토 anew into the picture, behind the figures.

  c5_time     sc.post(442, 577, 'c5_time', 'lens')      the time: the sky goes on faster and faster, stars draw threads
  c5_sea      sc.post(577, 722, 'c5_sea', 'lens')       the strength: a wave gets up against the sky in the east, the lights go out, lightning; at 702 one stroke, and all is as it was
  c5_roll     sc.post(722, 847, 'c5_roll', 'lens')      the will: the world turns over round her
  c5_quiet    sc.post(847, 934, 'c5_quiet', 'roll')     and you: a little warmth, nothing else
The first three stand in the layer of the lens, so the colours of the place (op_air) lie over them as over everything else; their shots have no lens of their own. The clock is the scene's: catch = the whole length.
EYE, YAW, LEAN are those of the camera in that shot (tools/story/scene_c5.py: they have to be changed together)."""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def place():
    """the painter of the place, without the lens of the item shader and the cards one looks into"""
    s = (HERE.parent / 'op_surf.glsl').read_text(encoding='utf-8')
    s = s[:s.index('// ----')]
    s = re.sub(r'^(// the camera, from the middle.*|vec3 op_eye\(\).*)$', '', s, flags=re.M)
    return s + (HERE / 'c5_place.glsl').read_text(encoding='utf-8')


def sheet():
    """the sheet of numbers of the place (tools/build_story_surf.py)"""
    if str(HERE.parent) not in sys.path:
        sys.path.insert(0, str(HERE.parent))
    import build_story_surf
    return build_story_surf.sheet()


def waves():
    """a sheet of waves that repeats at its edges (and has the texel of the other side round it, so that it may be read smoothly): red long hills, green foam torn into threads, blue small waves"""
    import numpy as np
    from PIL import Image
    n, k = 512, np.fft.fftfreq(512) * 512
    r = np.hypot(*np.meshgrid(k, k))
    r[0, 0] = 1

    def field(seed, lo, hi, slope):
        """noise of the waves lo .. hi (so many on the sheet); its levels lie evenly over 0 .. 1"""
        f = np.fft.fft2(np.random.default_rng(seed).standard_normal((n, n))) * r ** -slope * np.exp(-(r / hi) ** 4) * (1 - np.exp(-(r / lo) ** 4))
        v = np.fft.ifft2(f).real
        out = np.empty(n * n)
        out[np.argsort(v, axis=None)] = np.linspace(0, 1, n * n)
        return out.reshape(n, n)
    hills, small, a, b = field(5, 1.5, 24, 1.9), field(6, 8, 90, 1.5), field(7, 4, 60, 1.3), field(8, 4, 60, 1.3)
    lace = np.exp(-np.minimum(np.abs(a - .5), np.abs(b - .5)) / .045) * .75 + .25 * field(9, 20, 200, .8)
    im = np.stack([hills, lace, small], 2)
    im = np.pad(im, ((1, 1), (1, 1), (0, 0)), mode='wrap')
    return Image.fromarray(np.round(im * 255).astype(np.uint8), 'RGB').convert('RGBA')


def one(note, tex=(), pre=(), more=None, **define):
    return dict(depth=True, clock=15, catch=15, tex={'Sheet': 'c5_sheet', **dict(tex)}, head=place, note=note, define=define, **(dict(pre=list(pre), more=more) if pre else {}))


EFFECTS = {
    'c5_time': one('라이덴의 말 「시간」: 하늘이 점점 빨리 돈다', EYE='mix(vec3(1.75, 0.62, 3.70), vec3(2.30, 0.42, 4.85), gone / 135.0)', YAW='172.0', LEAN='-0.276'),
    'c5_sea': one('라이덴의 말 「힘」: 바다가 솟고 빛이 꺼진다', {'Wave': 'c5_wave'}, [dict(frag='c5_deep', out='deep', size=(960, 540))], {'Deep': 'deep'},
                  EYE='vec3(-5.2, 0.6, 3.2)', YAW='270.0', LEAN='-0.21', MAN='vec2(0.0, 7.0)', HER='vec2(2.4, 6.6)'),
    'c5_roll': one('라이덴의 말 「의지」: 그녀를 가운데 두고 세계가 뒤집힌다', EYE_Y='2.0', LEAN='0.0', MAN='vec2(-4.0, 3.9)', HER='vec2(4.0, 3.9)',
                   **{'WAY(t)': '(4.2 + 4.4 * smoothstep(4.0, 92.0, t) + 0.010 * max(t - 60.0, 0.0))'}),
    'c5_quiet': dict(depth=True, note='라이덴의 말 「그리고 넌」: 조용하고 조금 따뜻한 화면'),
}
TEXTURES = {'c5_sheet': sheet, 'c5_wave': waves}
