"""clip_sheet.py <rows.json> <out.jpg | out.gif> [--view right|left|front|back|az:Y,P|game:15,.42] [--ticks a:b:s] [--cols N] [--w W --h H] [--extent E] [--jobs N] [--skin rapi|2b|eve]
the rows of clip_dump.mjs as pictures (the rasteriser of replay.py); no server, no build. --rp: the unpacked resource pack; the ponytail is drawn with the skin eve only
views: right = the avatar's right side toward the viewer, game:15,.42 = the player's camera"""
import sys, os, json, argparse
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay as R
from PIL import Image
ap = argparse.ArgumentParser(); ap.add_argument('rows'); ap.add_argument('out'); ap.add_argument('--view', default='right'); ap.add_argument('--ticks', default='0:999:1'); ap.add_argument('--cols', type=int, default=9)
ap.add_argument('--w', type=int, default=200); ap.add_argument('--h', type=int, default=220); ap.add_argument('--extent', type=float, default=1.7); ap.add_argument('--jobs', type=int, default=1)
ap.add_argument('--rp', required=True); ap.add_argument('--up', type=float, default=1.1); ap.add_argument('--skin', default='rapi')
A = ap.parse_args(); rows = json.load(open(A.rows)); a, b, s = map(int, A.ticks.split(':'))
def job(r):
    e = [R.PV.Entity('item_display', (0, 0, 0), 0, 0, {'Tags': [], 'billboard': 'fixed', 'item': {'id': 'minecraft:paper', 'count': 1, 'components': {'minecraft:item_model': 'rlk:player_motion/' + ('weapons/sword' if n == 'weapon' else f'{A.skin}/{n}')}},
         'transformation': {'translation': v['t'], 'left_rotation': v['q'], 'scale': v['s'], 'right_rotation': [0, 0, 0, 1]}}, 0) for n, v in r['parts'].items() if A.skin == 'eve' or not n.startswith('hair')]
    im = R.render(e, R.floor_lines((0, 0, 0), [], 0.), A.view, A.w, A.h, A.rp, centre=(0, A.up, 0), extent=A.extent); R.ImageDraw.Draw(im).text((4, 3), r['label'], fill=(255, 224, 130), font=R.font(13)); return im
pick = rows[a:b + 1:s]
if A.jobs > 1:
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(A.jobs) as ex: im = list(ex.map(job, pick))
else: im = [job(r) for r in pick]
if A.out.endswith('.gif'): im[0].save(A.out, save_all=True, append_images=im[1:], duration=50 * s, loop=0)
else:
    c = min(A.cols, len(im)); W, H = im[0].size; sh = Image.new('RGB', (W * c, H * ((len(im) + c - 1) // c)))
    for i, x in enumerate(im): sh.paste(x, ((i % c) * W, (i // c) * H))
    sh.save(A.out, quality=88)
print(A.out, len(im))
