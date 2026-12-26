#!/usr/bin/env python3
"""build_story_fx.py: the effects of the story's scenes (tools/op_fx/**) -> data/rlk/function/story/fx/** and, in the resource pack, the font rlk:op and the models rlk:op/fx/*.

    python3 tools/build_story_fx.py [--resourcepack <unpacked rp>] [--datapack .]

A scene calls an effect once, where it happens: sc.fx(t, name, (x, y, z), yaw, pitch). It lives by itself and goes by itself; story/fx/clear takes everything away at once.
Directions: yaw 0 = south, 90 = west, 180 = north, pitch down is positive; "any" = it looks at the camera by itself. Lives in ticks, sizes in blocks; left, right, ahead as the direction looks.
Floors: y 201 in both places ("on the ground" = that height). The chunk of the place has to be loaded. A new effect is drawn from the tick after the call on.

name            place                        direction          lives   what it takes up, how to use it
bolt_sky        the point it strikes         any                22      14 up; two branches run to the ground 3.4 below the point (so the point belongs 3.4 above it), up to 4.5 aside
pillar          on the ground, her feet      any                60      24 up, 2.6 wide, its foot 4.5 wide; full after 6 ticks. Two ticks before bolt_sky; it stands behind the bolt and behind her
arcs            a blade, a hand              any                3 .. 4  .5 round the point; again and again, every 2 .. 5 ticks, the point a little elsewhere
rage            a fist .5 before the lens    any                2 .. 3  .3 round the point, its threads thin enough to be seen that near; every 1 .. 3 ticks, .15 nearer to the lens than the hand
rage_out        the same                     any                2 .. 3  .5 round the point: the last ticks before blast
ground          on the water, her feet       any                40      grows to 3.4 on every side, knee high
ripple          on the water                 any                24      .2 -> 1.6 across
wave            the middle of its edge,      where it flies     200     14 wide, 9 high, its body 5.6 deep behind the edge, the right end lower than the left; grown after 4 ticks. The water it
                1.4 above the water                                     throws up (from .8 aside outwards, 2.4 high) and the foam at its foot belong to it. Carry it every tick:
                                                                        tp @e[type=item_display,tag=rlk_st_wave,limit=1] x y z yaw pitch
                                                                        The picture shows it a tick later there: at tick t send it to where it shall be at t + 1. To ride it the camera stands
                                                                        2.2 .. 3.2 behind its place and .8 .. 1.1 above it; what it flies at is seen in the middle, the spray on the right
wake            on the water under the wave  where the wave     15      walls of water 3 high that run back and outwards (from 2.1 to 4.7 aside), one sees them from the front and from the side,
                                             flies                      not from behind; between them a trail of foam (18 ticks). Every 2 ticks, from the 4th tick of the wave on
wave_split      the wave where it is struck  where it flew      17      takes the wave away. The halves pass .8 .. 5.5 to the left and .5 .. 8.1 to the right between 3 behind and 12 ahead of the
                (place and direction of it)                             place: a camera in there has them before the lens (ticks 3 .. 13); on the line of flight or 9 aside it is free.
                                                                        They go into the water at tick 13, 12 ahead, 4.4 left and 5.4 right, and burst there by themselves (7.8 and 6 high)
splash          on the water                 any                20      3.7 high, 4 wide; foam 5 across
clash           where the blade touches      along the blade    2       sparks 1.3 to either side along the blade; every 2 ticks for 10 ticks, the point .1 before the wave's edge
rift_open       the middle of the slit       where people       stays   3.76 high (its lower end 1.88 below the place), 1.6 wide; a crack at 1, a slit at 5, open at 9. Seen from both sides. Behind
                                             come out                   it nobody is seen from the front: let them come out of it
rift_close      - (every open rift)          -                  7       its two sides go back into each other
land            on the ground                any                17      dust to 1.8 on every side, knee high
kick            on the ground, the foot      where the runner   17      three puffs, .3 .. 1.6 behind
                                             goes
wrist           the middle of the wrist      any                2       .3 across, .16 before the arm, towards the camera. One flicker; a good beat: 0 5 8 9 20 24 of 30 ticks. 4 commands, in play too.
                                                                        Tag rlk_st_wrist, if the hand moves fast: tp it along
blast           the fingertips               any                17      to be called with a white cover of two full ticks (0 3 1): lightning 2 to the left and down, less to the right (2 .. 5),
                                                                        smoke 3 across from 3 on
smoke           a zombie's feet              any                13      covers 1.4 x 2.2; take the body away at tick 3
far_light       behind the hills, their      any                900     92 wide, 46 up; its strongest part is 14 .. 25 up, below it is thinner so that trees before it do not turn violet. Made for
                foot (or up to 8 higher)                                95 away; there at once, breathes slowly, and flares up inside at ticks 38 and 42, 247 .. 253, 519, 713 and 717
far_light_off   -                            -                  -       it is gone at once: at a cut
petals          her feet                     where she looks    60      the white flash, the skein of light and the petals of her own fight, and a cloud of petals where her body stood.
                                                                        The body is the scene's: rig/look/form/fade1, fade2, fade3 at -1, 0, 1, gone at 2
step_water      the foot on the water        any                14      1.2 across, drops
leap_water      where the foot leaves it     where the runner   16      a ring 2.1 across, foam, a spray .6 high that lies back: made for a lens on the runner's right (it turns to the camera,
                                             goes                       its crest is on the left of the picture)

Vanilla sounds that go with them (event, pitch):
bolt_sky entity.lightning_bolt.thunder 1.2, entity.lightning_bolt.impact 1.4, item.trident.thunder 1.3 / pillar block.beacon.activate .6, block.respawn_anchor.ambient .7 /
arcs, rage block.amethyst_block.resonate 1.8, entity.bee.sting 2, soft / ground block.powder_snow.step .5 / ripple, step_water block.pointed_dripstone.drip_water, entity.player.swim 1.4 /
wave entity.breeze.wind_burst .5, entity.ender_dragon.flap .5, item.trident.riptide_3 .6 / wake entity.player.splash.high_speed .7 every 4 ticks / wave_split item.trident.return .5,
then at 13 the sounds of splash twice: entity.generic.splash .6, entity.player.splash.high_speed .5 / clash item.trident.hit_ground 1.4, block.anvil.land 1.8 soft, block.grindstone.use 1.7 /
rift_open block.glass.break .5, block.respawn_anchor.deplete .8 / rift_close block.glass.place .6, block.respawn_anchor.charge 1.6 / land entity.player.big_fall .8, block.grass.break .7 /
leap_water entity.player.splash.high_speed 1.3, block.mud.fall .6, soft / kick entity.player.attack.knockback .7, block.gravel.break .8 / wrist block.amethyst_block.hit 2, entity.bee.sting 2, soft / blast entity.generic.explode 1.4, entity.lightning_bolt.impact 1.6 /
smoke block.fire.extinguish .6, entity.zombie.death .7 / petals brings its own (boss/scarlet/fx/snd/petal_break)
"""
import argparse
import json
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from op_fx import card, effects, mesh, paint  # noqa: E402

HEAD = '# Generated by tools/build_story_fx.py - edit tools/op_fx/**, not this file.'


def functions():
    out = {**card.engine(), **effects.INNER}
    for name, fx in effects.EFFECTS.items():
        out.update(fx.functions(name))
    return {k: '\n'.join([HEAD, *v]) + '\n' for k, v in out.items()}


def put(p, data):
    """writes only what is new; -> 1 if it was"""
    data = data if isinstance(data, bytes) else data.encode('utf-8')
    if p.exists() and p.read_bytes() == data:
        return 0
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_bytes(data)
    return 1


def png(a):
    import struct
    import zlib
    h, w = a.shape[:2]
    chunk = lambda k, d: struct.pack('>I', len(d)) + k + d + struct.pack('>I', zlib.crc32(k + d))
    raw = b''.join(b'\0' + row.tobytes() for row in a)
    return b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b'')


def stale(folder, keep, pattern):
    n = 0
    for p in folder.rglob(pattern) if folder.exists() else []:
        if p not in keep:
            p.unlink()
            n += 1
    return n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', default=str(HERE.parent))
    ap.add_argument('--resourcepack')
    a = ap.parse_args()
    base = Path(a.datapack) / 'data/rlk/function/story/fx'
    fs = {base / f'{k}.mcfunction': v for k, v in functions().items()}
    n = sum(put(p, v) for p, v in fs.items())
    print(f'story/fx: {len(fs)} functions, {n} changed, {stale(base, fs, "*.mcfunction")} stale removed')
    if not a.resourcepack:
        return
    rlk = Path(a.resourcepack) / 'assets/rlk'
    jd = lambda o: json.dumps(o, separators=(',', ':'), ensure_ascii=False)
    out = {rlk / 'font/op.json': jd({'providers': paint.providers()})}
    out.update({rlk / f'textures/font/op/{n}.png': png(paint.draw(n)) for n in paint.PICS})
    out.update({rlk / f'textures/op/fx/{n}.png': png(f()) for n, f in mesh.SHEETS.items()})
    out.update({rlk / f'textures/op/fx/{n}.png.mcmeta': jd({'animation': {'frametime': t, 'width': mesh.SHEETS[n]().shape[1], 'height': mesh.SHEETS[n]().shape[0] // k}}) for n, (k, t) in mesh.FRAMES.items() if k > 1})
    for m in mesh.MODELS:
        out[rlk / f'models/item/op/fx/{m}.json'] = jd(mesh.model_json(m))
        out[rlk / f'items/op/fx/{m}.json'] = jd({'model': {'type': 'minecraft:model', 'model': f'rlk:item/op/fx/{m}', 'tints': [{'type': 'minecraft:constant', 'value': 0xFFFDFC}]}})
    n = sum(put(p, v) for p, v in out.items())
    gone = sum(stale(rlk / d, out, g) for d, g in (('textures/font/op', '*.png'), ('textures/op/fx', '*.png*'), ('models/item/op/fx', '*.json'), ('items/op/fx', '*.json')))
    atlas = Path(a.resourcepack) / 'assets/minecraft/atlases/items.json'
    j = json.loads(atlas.read_text(encoding='utf-8'))
    mine = [{'type': 'minecraft:single', 'resource': f'rlk:op/fx/{n}'} for n in mesh.SHEETS]
    rest = [s for s in j['sources'] if not str(s.get('resource', '')).startswith('rlk:op/fx/')]
    if [s for s in j['sources'] if s not in rest] != mine:
        j['sources'] = rest + mine
        atlas.write_text(json.dumps(j, indent=2), encoding='utf-8')
        n += 1
    print(f'resource pack: {len(out)} files, {n} changed, {gone} stale removed')


if __name__ == '__main__':
    main()
