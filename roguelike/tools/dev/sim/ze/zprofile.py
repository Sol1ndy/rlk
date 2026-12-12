#!/usr/bin/env python3
"""zprofile.py <roguelike> [--json out.json] [--only a,b] [--top N]: where the server tick goes, per scenario (round Z lane ZE).

Scenarios (zworld.py drives the game's own entry points): lobby idle / walking (루미네 and the rig character 아를레키노),
a room with no fight, the door tick (a closed door is approached: room/door_reveal builds the zone behind it), the zone-entry
tick, the wave-spawn tick, a room fight with 3 / 8 / 15 chapter-1 mobs (the player clicks every 9 ticks), a kill tick,
a mid-boss fight and the 홍련 fight (engine share = everything outside mboss/main and the boss module).

Per scenario: commands a tick (avg / median / worst tick) and the dear kinds (zsim.py's counters), the top functions by
inclusive commands, the top functions by unbounded @e scans, entity NBT traffic and packet-making commands.
"""
import collections
import json
import math
import sys
import threading
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from zworld import (Meter, new_world, start_run, walker, click, doors, move_body, zone_of, mobs, body, pctx, face,  # noqa: E402
                    ROOT)
from zsim import COUNTERS  # noqa: E402

SHOW = ('cmds', 'scans', 'visits', 'near', 'nbt_r', 'nbt_w', 'nbt_wc', 'pnbt_r', 'pnbt_w', 'macro', 'macro_new', 'summon', 'kill',
        'blocks', 'particle', 'sound', 'text', 'tp', 'if_items', 'pkt')
RES = collections.OrderedDict()
ERR = {}
SCALE = 1.0             # ztrace.py shortens the long spans


def T(n):
    return max(1, int(n * SCALE))


def record(name, s, m, note=''):
    su = m.summary()
    w = m.worst
    RES[name] = {'note': note, 'sum': su, 'top': m.top(28),
                 'scan_top': m.top_cost('scans', 10), 'visit_top': m.top_cost('visits', 10),
                 'nbt_top': sorted(((f, (c['nbt_r'] + c['nbt_w'] + c['pnbt_r'] + c['pnbt_w']) / len(m.rows)) for f, c in m.fcost.items()
                                    if c['nbt_r'] + c['nbt_w'] + c['pnbt_r'] + c['pnbt_w']), key=lambda x: -x[1])[:10],
                 'pkt_top': m.top_cost('pkt', 10), 'macro_top': m.top_cost('macro', 6),
                 'worst': {'tick': w[1], 'row': {k: w[3][k] for k in COUNTERS if w[3][k]},
                           'top': w[2].most_common(14)},
                 'series': [r['cmds'] for r in m.rows]}
    ERR[name] = s.errors.most_common(8)
    s.errors.clear()
    c = su['cmds']
    print(f'[{name}] cmds avg {c["avg"]:.0f} p50 {c["p50"]} max {c["max"]} | scans {su["scans"]["avg"]:.0f} visits '
          f'{su["visits"]["avg"]:.0f} | nbt r/w {su["nbt_r"]["avg"]:.1f}/{su["nbt_w"]["avg"]:.1f} player '
          f'{su["pnbt_r"]["avg"]:.1f}/{su["pnbt_w"]["avg"]:.1f} | macro {su["macro"]["avg"]:.1f} | pkt {su["pkt"]["avg"]:.1f} '
          f'| ents {su["ents"]}', flush=True)


def set_char(s, cid):
    s.call('rlk:char/switch', pctx(s), {'id': cid})
    for _ in range(30):
        s.tick()


def lobby(dp, char, tag):
    s = new_world(dp)
    if char != 'lumine':
        set_char(s, char)
    for _ in range(40):
        s.tick()
    s.errors.clear()
    record(f'lobby idle ({tag})', s, Meter(s).run(T(200)))
    record(f'lobby walk ({tag})', s, Meter(s).run(T(280), walker(sprint=True, period=40)), 'W + sprint, the camera turns 3 deg a tick for 30 of every 70 ticks')
    return s


def hp_scen(dp):
    """The camera player's own vanilla state (round Z, the player NBT reads): idle in the lobby while the game hurts the player
    (3, 0.3 and 5 points, one of them on the every-10th-tick read), empties part of the food bar and an operator clears the
    effects - the health tick, the hunger line and night vision must answer in the same tick as before."""
    s = new_world(dp)
    for _ in range(40):
        s.tick()
    s.errors.clear()
    hurt = {5: '3', 6: '0.3', 31: '5', 77: '1'}

    def before(s, k):
        if k in hurt:
            s.cmd(['damage', '@a[tag=player,limit=1]', hurt[k]], pctx(s))
        if k == 20:                             # the food bar drops inside the player's own tick, and that tick ends by setting the
            s.player.nbt['foodLevel'] = 17      # `food` criterion (ServerPlayer.doTick): both are in place before the next functions
            for obj, crit in s.criteria.items():
                if crit == 'food':
                    s.setsc(('e', s.player.id), obj, 17)
        if k == 48:
            s.player.effects.pop('minecraft:night_vision', None)
    record('lobby idle, the camera player hurt / hungry / effects cleared', s, Meter(s).run(100, before))
    return s


def fighter(period=9):
    """Face the nearest mob, walk at it when far, click every `period` ticks."""
    def before(s, k):
        ms = mobs(s)
        b = body(s)
        if ms:
            tgt = min(ms, key=lambda e: math.dist(e.pos, b.pos))
            face(s, tgt.pos)
            d = math.dist(tgt.pos, b.pos)
            s.inputs = {'f'} if d > 2.2 else set()
        else:
            s.inputs = set()
        if k % period == 0:
            click(s)
        # the scripted player does not dodge: top the health up between ticks so the fight lasts (not part of any tick)
        P = ('e', s.player.id)
        if (s.sc(P, 'curHealth') or 0) * 2 < (s.sc(P, 'maxHealth') or 0):
            s.setsc(P, 'curHealth', s.sc(P, 'maxHealth'))
    return before


def circler(turn=9.0):
    def before(s, k):
        s.inputs = {'f', 'sprint'}
        s.player.rot[0] = (s.player.rot[0] + turn + 180) % 360 - 180
    return before


def set_mobs(s, n, hp=1000000):
    """Bring the wave to n mobs with the game's own spawner (room/mob_loop as the zone marker), and make them last."""
    z = zone_of(s, s.sc('#combat', 'room'))
    cur = mobs(s)
    for e in cur[n:]:
        s.call('rlk:util/noop', ROOT) if False else None
        s.kill_ent(e)
    s.ents = [e for e in s.ents if e.alive]
    if len(cur) < n:
        s.setsc('#mobN', 'tmp', n - len(cur))
        from zsim import Ctx
        s.call('rlk:room/mob_loop', Ctx(z, tuple(z.pos), tuple(z.rot)))
    for _ in range(3):
        s.tick()
    if hp:
        for e in mobs(s):
            s.setsc(('e', e.id), 'mhpM', hp)
            s.setsc(('e', e.id), 'mhpC', hp)
    return len(mobs(s))


def run_scen(dp):
    s = new_world(dp)
    start_run(s)
    s.errors.clear()
    record('room, no fight (standing)', s, Meter(s).run(T(200)))
    record('room, no fight (walking)', s, Meter(s).run(T(140), circler()), 'W + sprint in a 2.7-block circle inside the first zone')
    d = doors(s, 1)[0]
    b = body(s)
    dx, dz = d.pos[0] - b.pos[0], d.pos[2] - b.pos[2]
    L = math.hypot(dx, dz)
    s.inputs = set()
    move_body(s, (d.pos[0] - dx / L * 3.2, 201.0, d.pos[2] - dz / L * 3.2))
    for _ in range(6):
        s.tick()
    move_body(s, (d.pos[0] - dx / L * 2.0, 201.0, d.pos[2] - dz / L * 2.0))
    record('door: the tick it opens (+4 after)', s, Meter(s).run(5), 'tick 0 = room/door_reveal builds the zone behind the door')
    z2 = zone_of(s, 2)
    move_body(s, (z2.pos[0], z2.pos[1], z2.pos[2]))
    record('zone entry (first 19 ticks: seal, floor wave)', s, Meter(s).run(19))
    record('wave spawn (4 ticks around it)', s, Meter(s).run(4), 'room/mob_wave: every mob of the wave is summoned in one tick')
    n0 = len(mobs(s))
    record(f'room fight, the wave as spawned ({n0} mobs)', s, Meter(s).run(60, fighter()))
    for n in (3, 8, 15):
        got = set_mobs(s, n)
        for _ in range(10):
            s.tick()
        s.errors.clear()
        record(f'room fight {got} mobs', s, Meter(s).run(T(200), fighter()), 'mobs with 1 000 000 HP so the count stays; a click every 9 ticks')
    # kills: the same 15 with their own HP back, then the player clicks until the room is clear
    for e in mobs(s):
        s.setsc(('e', e.id), 'mhpM', 30)
        s.setsc(('e', e.id), 'mhpC', 1)
    m = Meter(s)
    k = 0
    f = fighter(3)
    while mobs(s) and k < 400:
        m.tick(lambda s_, k=k: f(s_, k))
        k += 1
    m.run(30)
    record('kills until the room is clear (15 mobs at 1 HP) + 30 ticks', s, m, 'gold, heal orbs, xp, the clear tick')
    return s


def elem_scen(dp):
    """A room fight with 8 lasting mobs while the basic attack is infused with each element in turn (attach, reactions,
    timers, the icons over the mobs), then physical; a click every 5 ticks."""
    s = new_world(dp)
    start_run(s)
    d = doors(s, 1)[0]
    b = body(s)
    dx, dz = d.pos[0] - b.pos[0], d.pos[2] - b.pos[2]
    L = math.hypot(dx, dz)
    move_body(s, (d.pos[0] - dx / L * 2.0, 201.0, d.pos[2] - dz / L * 2.0))
    for _ in range(5):
        s.tick()
    z2 = zone_of(s, 2)
    move_body(s, (z2.pos[0], z2.pos[1], z2.pos[2]))
    for _ in range(26):
        s.tick()
    set_mobs(s, 8, hp=200000)
    s.errors.clear()
    m = Meter(s)
    for el in ('fire', 'water', 'thunder', 'ice', 'grass', 'fire', 'wind', 'water', 'rock', 'thunder', 'grass', 'water', 'ice',
               'rock', 'physical'):
        s.call('rlk:element/infuse', pctx(s), {'id': el})
        m.run(T(40), fighter(5))
    record('room fight 8 mobs, every element in turn', s, m, 'element/infuse changes every 40 ticks; a click every 5 ticks')
    return s


def boss_scen(dp, name, cmd, macro, mods, wait=120):
    s = new_world(dp)
    s.storage.setdefault('rlk:room', {})['ready'] = __import__('zsim').Byte(1)
    s.storage.setdefault('rlk:config', {})['start_picks'] = 0
    s.call(cmd, pctx(s), macro)
    pre = Meter(s)
    k = 0
    while s.sc('#mbLive', 'mb') != 1 and k < 6000:        # the arena is built over many ticks, then the fight starts by itself
        pre.tick()
        k += 1
    record(name + ': before it (arena build, entry)', s, pre, f'{k} ticks from the test command to the first fight tick')
    for _ in range(wait):
        s.tick()
    s.errors.clear()
    m = Meter(s).run(T(300), fighter())
    record(name, s, m)
    r = RES[name]
    n = len(m.rows)
    mod = sum(m.incl[f] for f in mods) / n
    r['engine_share'] = r['sum']['cmds']['avg'] - mod
    r['module'] = {f: m.incl[f] / n for f in mods}
    r['live'] = {'mbLive': s.sc('#mbLive', 'mb'), 'mbOn': s.sc('#mbOn', 'mb')}
    print(f'    engine share {r["engine_share"]:.0f} of {r["sum"]["cmds"]["avg"]:.0f}; module {r["module"]}; {r["live"]}')
    return s


def main():
    dp = sys.argv[1]
    only = None
    out = None
    a = sys.argv[2:]
    while a:
        if a[0] == '--only':
            only = set(a[1].split(','))
            a = a[2:]
        elif a[0] == '--json':
            out = a[1]
            a = a[2:]
        else:
            a = a[1:]
    t0 = time.time()
    if not only or 'lobby' in only:
        lobby(dp, 'lumine', '루미네')
        lobby(dp, 'arlecchino', '아를레키노')
    if not only or 'room' in only:
        run_scen(dp)
    if only and 'elem' in only:
        elem_scen(dp)
    if only and 'hp' in only:
        hp_scen(dp)
    if not only or 'mboss' in only:
        boss_scen(dp, 'mid-boss fight (파수꾼)', 'rlk:mboss/test/start', {'id': 'guardian'}, ['rlk:mboss/main'])
    if not only or 'hr' in only:
        boss_scen(dp, '홍련 fight', 'rlk:boss/test/special', {'id': 'scarlet'}, ['rlk:mboss/main'], wait=200)
    print(f'wall {time.time() - t0:.0f} s')
    for k, v in ERR.items():
        if v:
            print('sim errors', k, v)
    if out:
        Path(out).write_text(json.dumps({'res': RES, 'err': {k: [(str(a), b) for a, b in v] for k, v in ERR.items()}},
                                        ensure_ascii=False, indent=1), encoding='utf-8')


if __name__ == '__main__':
    t = threading.Thread(target=main)
    t.start()
    t.join()
