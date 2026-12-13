#!/usr/bin/env python3
"""real_death.py <roguelike> [--keep]: the death sequence of round D (lane DS) on the REAL 26.3 server, played by the headless
protocol player of tools/dev/prof (README there: the profiling server $RLK_DEV/mcprof, the same lock as loadcheck).

    RLK_DEV=<dev folder> python3 tools/dev/sim/dt/real_death.py .          (from the datapack root; about 2 minutes; /reload is not played: see ds_progress.md)

What the simulator suite (test_death.py) cannot show and this run does:
  - the server does not kill the player: no death screen packet (player_combat_kill), the vanilla health stays full (1024)
  - every summon / data merge / tp / title command of the sequence is accepted by the real command parser at RUN time
    (text displays with their text, markers, the interaction, the room's blocks, the avatar's NBT)
  - the title packets the client is sent, in order and with their client tick: clear at T 0, the fade (times + the glyph of
    font rlk:fade), the two holds, the lift (times only), 돌아가기's fade and the lobby's
  - the real click (the attack packet on the input shield / on the room's interaction in developer mode), the real look ray
  - rlk:fix in the room, a real /kill in the room and the respawn after it, a death signal on the vanilla death screen,
    leaving the game in the room and joining again
It cannot show: the picture (nobody renders anything here), the movement lock of developer mode (the headless player never
sends a position), sounds.

The player script is written to <dev>/ds_death_script.txt, the bot's output to <dev>/ds_death_bot.log; the server log is
<dev>/mcprof/run.log. Prints one line per check; exit 1 on any failure. --keep leaves the server running.
"""
import os
import re
import subprocess
import sys
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ARGS = [a for a in sys.argv[1:] if not a.startswith('--')]
KEEP = '--keep' in sys.argv
DP = Path(ARGS[0]).resolve() if ARGS else HERE.parents[3]
DEV = Path(os.environ.get('RLK_DEV') or sys.exit('set RLK_DEV to the dev folder (README 0-8)'))
PROF = DP / 'tools/dev/prof'
ENV = {k: v for k, v in os.environ.items() if k not in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS')}

# the two buttons from the eye (120.5, 196.62, 3.5): 돌아가기 at x 119.2, 각성 at x 121.8, y 194.41, z 9.92
YAW, PITCH = 11.45, 18.6

Q_STATE = ['scoreboard players get Bot dthP', 'scoreboard players get Bot dthT', 'scoreboard players get Bot dead', 'scoreboard players get Bot curHealth',
           'data get entity Bot Health', 'data get entity Bot Pos', 'execute if entity @e[tag=rlk_dth]', 'scoreboard players get #dthOn tmp']
Q_AV = ['data get entity @e[tag=rlk_av,limit=1] Pos', 'data get entity @e[tag=rlk_av,limit=1] Tags', 'data get entity @e[tag=rlk_av,limit=1] Invulnerable',
        'data get entity @e[tag=rlk_av,limit=1] NoGravity', 'data get entity @e[tag=rlk_av,limit=1] Rotation', 'data get entity @e[tag=rlk_av,limit=1] Health']


def sec(label, *groups):
    out = [f'con say SEC {label}']
    for g in groups:
        out += [f'con {q}' for q in g]
    return out + ['wait 2']


def script():
    # The profiling world keeps what earlier sessions left: a dead player respawns (ignored by the server when alive), old
    # mobs go, developer mode goes, rlk:fix makes the player whole. (A player that has not sent `player_loaded` - this one
    # never does - is invulnerable for 60 ticks after a join / respawn: every /kill below waits longer than that.)
    L = ['itype 70', 'wait 40', 'respawn', 'wait 90', 'con kill @e[tag=rlk_mob]', 'con kill @e[tag=rlk_cmb]', 'con execute as Bot run function rlk:dev/off',
         'con execute as Bot at @s run function rlk:fix', 'wait 150']
    # ---- F5 (the avatar), the lobby, one mob alive beside the body
    L += ['look 0 5']
    L += sec('pre', Q_STATE, Q_AV)
    L += ['con execute as Bot at @s run function rlk:cm/test {t:"sw"}', 'wait 3', 'mark die', 'con scoreboard players set Bot curHealth 0', 'wait 10']
    L += sec('t10', Q_STATE, Q_AV)
    # a hit on the avatar, a heal, a second death signal, clicks, right clicks
    L += ['con damage @e[tag=rlk_av,limit=1] 6 minecraft:mob_attack', 'con execute as Bot run function rlk:player/die', 'attack 6 2', 'use 4 2', 'release', 'wait 6']
    L += sec('t30', Q_STATE, Q_AV)
    L += ['wait 36']
    L += sec('room', Q_STATE, Q_AV, ['data get entity Bot Rotation', 'data get entity @e[tag=rlk_dth_ttl,limit=1] text', 'data get entity @e[tag=rlk_dth_b1,limit=1] text',
                                     'data get entity @e[tag=rlk_dth_b2,limit=1] text', 'execute if entity @e[tag=rlk_dth_k1]', 'execute if entity @e[tag=rlk_dth_k2]',
                                     'execute if block 113 188 0 minecraft:black_concrete', 'execute if block 120 194 3 minecraft:barrier',
                                     'execute if block 120 197 7 minecraft:light', 'execute if entity @e[tag=rlk_cmb]', 'data get storage rlk:death ret'])
    L += ['con kill @e[tag=rlk_mob]', 'con kill @e[tag=rlk_cmb]', 'wait 20', f'look {YAW} {PITCH}', 'wait 4']
    L += sec('hov2', ['scoreboard players get #dthHov tmp', 'data get entity @e[tag=rlk_dth_b2,limit=1] background', 'data get entity @e[tag=rlk_dth_b1,limit=1] background'])
    L += [f'look -{YAW} {PITCH}', 'wait 4']
    L += sec('hov1', ['scoreboard players get #dthHov tmp', 'data get entity @e[tag=rlk_dth_b2,limit=1] background', 'data get entity @e[tag=rlk_dth_b1,limit=1] background'])
    L += ['mark awaken', 'attack 1 1', 'wait 6']
    L += sec('awaken', Q_STATE)
    L += ['look 0 0', 'wait 4']
    L += sec('hov0', ['scoreboard players get #dthHov tmp'])
    L += ['attack 1 1', 'wait 6']
    L += sec('miss', Q_STATE)
    L += [f'look {YAW} {PITCH}', 'wait 4', 'mark back', 'attack 1 1', 'wait 4']
    L += sec('back4', Q_STATE)
    L += ['wait 26']
    L += sec('back', Q_STATE, Q_AV, ['data get entity Bot RootVehicle.Entity.Tags'])
    # ---- a death signal while kneeling changes nothing; rlk:fix in the room: alive again at the death spot
    L += ['wait 20', 'mark fix', 'con scoreboard players set Bot curHealth 0', 'wait 75']
    L += sec('fx_pre', Q_STATE, ['data get storage rlk:death ret'])
    L += ['con execute as Bot at @s run function rlk:fix', 'wait 10']
    L += sec('fx_post', Q_STATE, Q_AV, ['data get entity Bot RootVehicle.Entity.Tags'])
    # ---- a real /kill in the room, the respawn
    L += ['wait 20', 'mark vkill', 'con scoreboard players set Bot curHealth 0', 'wait 75']
    L += sec('vk_pre', Q_STATE)
    L += ['con kill Bot', 'wait 10']
    L += sec('vk', Q_STATE)
    L += ['respawn', 'wait 30']
    L += sec('vk_resp', Q_STATE)
    # a death signal on the vanilla death screen starts nothing
    L += ['wait 70', 'con kill Bot', 'wait 10', 'con execute as Bot run function rlk:player/die', 'wait 10']
    L += sec('vk2', Q_STATE)
    L += ['respawn', 'wait 30']
    # ---- developer mode: the body is the player
    L += ['wait 60', 'con execute as Bot at @s run function rlk:dev/on', 'wait 40', 'look 0 5']
    L += sec('dev_pre', Q_STATE, ['execute if entity @e[tag=rlk_av]', 'data get entity Bot Tags'])
    L += ['mark devdie', 'con scoreboard players set Bot curHealth 0', 'wait 10']
    L += sec('dev_t10', Q_STATE, ['attribute Bot minecraft:movement_speed get', 'attribute Bot minecraft:jump_strength get', 'attribute Bot minecraft:knockback_resistance get'])
    L += ['wait 60']
    L += sec('dev_room', Q_STATE, ['execute if entity @e[tag=rlk_dth_int]', 'data get entity Bot Rotation'])
    L += ['wait 20', f'look {YAW} {PITCH}', 'wait 4']
    L += sec('dev_hov2', ['scoreboard players get #dthHov tmp'])
    L += ['mark devback', 'attack 1 1', 'wait 30']
    L += sec('dev_back', Q_STATE, ['attribute Bot minecraft:movement_speed get', 'attribute Bot minecraft:jump_strength get'])
    L += ['con execute as Bot at @s run function rlk:dev/off', 'wait 20']
    L += sec('end', Q_STATE)
    # ---- the player leaves the game in the room (the second session below finds how the pack resolved it)
    L += ['mark quit', 'con scoreboard players set Bot curHealth 0', 'wait 75']
    L += sec('q_pre', Q_STATE)
    L += ['quit']
    return '\n'.join(L) + '\n'


def script2():
    L = ['itype 70', 'wait 120']
    L += sec('relog', Q_STATE, Q_AV)
    L += ['wait 5', 'quit']
    return '\n'.join(L) + '\n'


PKT_SRC = '''
PKT_NAMES = {14: 'clear_titles', 114: 'subtitle', 116: 'title', 117: 'times', 69: 'DEATH_SCREEN', 106: 'health', 84: 'respawn'}
def PKT(pid, d, tick):
    if pid not in PKT_NAMES: return
    x = ''
    if pid == 117: x = '%d %d %d' % struct.unpack('>iii', d[:12])
    elif pid == 116: x = ('fade' if b'rlk:fade' in d else 'hud' if b'rlk:hud' in d else 'other') + ' len=%d' % len(d)
    elif pid == 106: x = '%.1f' % struct.unpack('>f', d[:4])[0]
    elif pid == 114: x = 'len=%d' % len(d)
    print('PKT', tick, PKT_NAMES[pid], x, flush=True)

'''


def bot_source():
    src = (PROF / 'bot.py').read_text(encoding='utf-8')
    # consecutive `con` lines go to the console in one write: the server runs them in one tick (one sample = one tick)
    e = "                elif a[0] == 'con': open(FIFO, 'w').write(' '.join(a[1:]) + '\\n')\n"
    assert src.count(e) == 1, 'tools/dev/prof/bot.py changed: the con line is not there'
    src = src.replace(e, "                elif a[0] == 'con':\n                    buf = ' '.join(a[1:]) + '\\n'\n"
                         "                    while pc < len(script) and script[pc][0] == 'con': buf += ' '.join(script[pc][1:]) + '\\n'; pc += 1\n"
                         "                    open(FIFO, 'w').write(buf)\n")
    a = "                cnt[pid] = cnt.get(pid, 0) + 1; nbytes += len(d)\n"
    b = "                elif a[0] == 'itype': INTERACTION_TYPE = int(a[1])\n"
    c = "def main():\n"
    assert src.count(a) == 1 and src.count(b) == 1 and src.count(c) == 1, 'tools/dev/prof/bot.py changed: the three patch points are not there'
    src = src.replace(a, a + "                PKT(pid, d, tick)\n")
    src = src.replace(b, b + "                elif a[0] == 'respawn': c.send(12, vi(0))\n"
                             "                elif a[0] == 'release': c.send(41, vi(5) + struct.pack('>q', 0) + b'\\x00' + vi(seq)); seq += 1\n")
    return src.replace(c, PKT_SRC + c)


N = [0]
FAILS = []


def ck(name, ok, detail=''):
    N[0] += 1
    if not ok:
        FAILS.append(name)
    print(('ok   ' if ok else 'FAIL ') + name + ('' if ok else f'  | {detail}'), flush=True)


def parse(log):
    """SEC label -> the console answers that followed it (the say line up to the next say line)."""
    secs, cur = {}, None
    for line in log.splitlines():
        m = re.search(r'\]: (?:\[Not Secure\] )?\[Server\] SEC (\S+)', line)
        if m:
            cur = secs.setdefault(m.group(1), [])
            continue
        if cur is not None and ']: ' in line:
            x = line.split(']: ', 1)[1]
            cur.append(x[len('System chat: '):] if x.startswith('System chat: ') else x)
    return secs


def score(lines, holder, obj):
    for l in lines:
        m = re.match(rf'{re.escape(holder)} has (-?\d+) \[{obj}\]', l)
        if m:
            return int(m.group(1))
    return None


def nbt(lines, who, n=0):
    """The n-th `data get` answer of an entity (in the order asked)."""
    r = [l.split('entity data: ', 1)[1] for l in lines if l.startswith(who + ' has the following entity data: ')]
    return r[n] if n < len(r) else None


def nums(s):
    return [float(x) for x in re.findall(r'-?\d+(?:\.\d+)?(?:E-?\d+)?', s or '')]


def near(a, b, d=0.06):
    return len(a) >= len(b) and all(abs(x - y) <= d for x, y in zip(a, b))


def tests(secs):
    return lambda label: [l for l in secs.get(label, []) if l.startswith('Test ')]


def main():
    sp = DEV / 'ds_death_script.txt'
    sp.write_text(script(), encoding='utf-8')
    bp = DEV / 'ds_death_bot.py'
    bp.write_text(bot_source(), encoding='utf-8')
    env = dict(ENV, RLK_DEV=str(DEV), PROF_MAX='600')
    print(subprocess.run(['bash', str(PROF / 'srv.sh'), 'start', str(DP)], env=env, capture_output=True, text=True).stdout.strip(), flush=True)
    try:
        t0 = time.time()
        r = subprocess.run([sys.executable, str(bp), '25565', 'Bot', str(sp), str(DEV / 'ds_death_st.json')], env=env, capture_output=True, text=True, timeout=400)
        time.sleep(3)
        sp2 = DEV / 'ds_death_script2.txt'
        sp2.write_text(script2(), encoding='utf-8')
        r2 = subprocess.run([sys.executable, str(bp), '25565', 'Bot', str(sp2), str(DEV / 'ds_death_st2.json')], env=env, capture_output=True, text=True, timeout=120)
        (DEV / 'ds_death_bot.log').write_text(r.stdout + r.stderr + '\n==== second session\n' + r2.stdout + r2.stderr, encoding='utf-8')
        print(f'the player\'s session: {time.time() - t0:.0f} s', flush=True)
        time.sleep(1)
    finally:
        if not KEEP:
            subprocess.run(['bash', str(PROF / 'srv.sh'), 'stop'], env=env, capture_output=True, text=True)
    log = (DEV / 'mcprof/run.log').read_text(encoding='utf-8', errors='replace')
    bot = r.stdout
    secs = parse(log)
    S = lambda label, obj, holder='Bot': score(secs.get(label, []), holder, obj)   # noqa: E731
    T = tests(secs)
    P = lambda label, who='Bot', n=0: nbt(secs.get(label, []), who, n)             # noqa: E731
    ROOM, AVR = [120.5, 195.0, 3.5], [120.5, 196.0, 7.8]

    ck('both sessions reached their end (the last sections are there)', 'q_pre' in secs and 'relog' in secs and 'DISCONNECT' not in bot + r2.stdout, (bot[-300:], r2.stdout[-300:]))
    bad = [l for l in log.splitlines() if re.search(r'/ERROR\]|OutOfMemory|Unknown or incomplete|Incorrect argument|Expected |unexpected error', l)
           and 'minecraftservices' not in l]
    ck('the server log has no error line', not bad, bad[:5])

    # ---- F5
    pos0 = nums(P('pre'))
    av0 = nums(P('pre', 'Mannequin'))
    ck('before: alive, no sequence, an avatar', S('pre', 'dead') == 0 and S('pre', 'dthP') in (0, None) and len(av0) == 3, secs.get('pre'))
    ck('T ~10: not killed - dead 1, dthP 1, the vanilla health still full (1024), curHealth 0', S('t10', 'dead') == 1 and S('t10', 'dthP') == 1 and nums(P('t10', 'Bot', 0)) == [1024.0]
       and S('t10', 'curHealth') == 0, secs.get('t10'))
    ck('T ~10: the avatar is where it was, invulnerable, still the body', near(nums(P('t10', 'Mannequin', 0)), av0, 0.05) and 'rlk_body' in (P('t10', 'Mannequin', 1) or '')
       and (P('t10', 'Mannequin', 2) or '').startswith('1b'), secs.get('t10'))
    hp0, hp1 = nums(P('t10', 'Mannequin', 5)), nums(P('t30', 'Mannequin', 5))
    ck('T ~30: a hit on the avatar, a second death signal, clicks and right clicks changed nothing (avatar health, place, dthP 1, the clock runs on)',
       hp0 == hp1 and near(nums(P('t30', 'Mannequin', 0)), av0, 0.05) and S('t30', 'dthP') == 1 and 15 <= S('t30', 'dthT') <= 40, (hp0, hp1, secs.get('t30')))
    ck('the room: dthP 2, the player at 120.5 195 3.5 facing south, the vanilla health full', S('room', 'dthP') == 2 and near(nums(P('room', 'Bot', 1)), ROOM)
       and near(nums(P('room', 'Bot', 2)), [0.0, 0.0], 0.1) and nums(P('room', 'Bot', 0)) == [1024.0], secs.get('room'))
    ck('the room: the avatar at 120.5 196 7.8 facing the camera, no gravity, invulnerable, not the body',
       near(nums(P('room', 'Mannequin', 0)), AVR) and 'rlk_body' not in (P('room', 'Mannequin', 1) or 'rlk_body') and (P('room', 'Mannequin', 2) or '').startswith('1b')
       and (P('room', 'Mannequin', 3) or '').startswith('1b') and abs(abs(nums(P('room', 'Mannequin', 4))[0]) - 180) < 0.1, secs.get('room'))
    txt = ' '.join(l for l in secs.get('room', []) if 'Text Display' in l)
    ck('the room: the three text displays carry 사망했습니다! / 각성 / 돌아가기, six hit markers, the black lining (12-13c): ten entities in all', '사망했습니다!' in txt and '각성' in txt and '돌아가기' in txt
       and [t for t in T('room')][:3] == ['Test passed. Count: 10', 'Test passed. Count: 3', 'Test passed. Count: 3'], (txt[:200], T('room')))
    ck('the room: the box is built (black concrete at a corner, a barrier under the player, the light by the avatar), the mob of the death spot is still alive',
       len(T('room')) >= 7 and all(t.startswith('Test passed') for t in T('room')[3:7]), T('room'))
    ret = nums(next((l for l in secs.get('room', []) if l.startswith('Storage rlk:death')), ''))
    ck('the room: the death spot is remembered (storage rlk:death ret = the avatar\'s place before)', near(ret, av0, 0.05), (ret, av0))
    b2 = [l for l in secs.get('hov2', []) if 'Text Display' in l]
    b1 = [l for l in secs.get('hov1', []) if 'Text Display' in l]
    ck('looking at 돌아가기: #dthHov 2, its background lit, 각성\'s not', S('hov2', 'tmp', '#dthHov') == 2 and len(b2) == 2 and '-665833424' in b2[0] and '-1608507352' in b2[1], secs.get('hov2'))
    ck('looking at 각성: #dthHov 1, its background lit, 돌아가기\'s not', S('hov1', 'tmp', '#dthHov') == 1 and len(b1) == 2 and '-1608507352' in b1[0] and '-665833424' in b1[1], secs.get('hov1'))
    ck('각성 clicked: nothing changes (dthP 2, dead 1, in the room)', S('awaken', 'dthP') == 2 and S('awaken', 'dead') == 1 and near(nums(P('awaken', 'Bot', 1)), ROOM), secs.get('awaken'))
    ck('looking between the buttons: #dthHov 0, a click does nothing', S('hov0', 'tmp', '#dthHov') == 0 and S('miss', 'dthP') == 2, (secs.get('hov0'), secs.get('miss')))
    ck('돌아가기 clicked: dthP 3 while the screen goes black, still in the room', S('back4', 'dthP') == 3 and near(nums(P('back4', 'Bot', 1)), ROOM), secs.get('back4'))
    lob = nums(P('back', 'Bot', 1))
    ck('after 돌아가기: alive (dead 0, curHealth full), no sequence, the room\'s entities gone, out of the room (the lobby)', S('back', 'dead') == 0 and S('back', 'dthP') == 0
       and (S('back', 'curHealth') or 0) > 0 and T('back')[0].startswith('Test failed') and len(lob) == 3 and not near(lob, ROOM, 3.0), secs.get('back'))
    ck('after 돌아가기: the avatar is the body again (tag, gravity, vulnerable), the player rides its seat', 'rlk_body' in (P('back', 'Mannequin', 1) or '')
       and not (P('back', 'Mannequin', 2) or '0b').startswith('1b') and not (P('back', 'Mannequin', 3) or '0b').startswith('1b')
       and 'rlk_av' in (P('back', 'Bot', 2) or ''), secs.get('back'))

    # ---- rlk:fix, /kill
    ck('rlk:fix in the room: alive again at the death spot (dead 0, no sequence, no room entity, the avatar the body, the seat ridden)', S('fx_pre', 'dthP') == 2
       and S('fx_post', 'dthP') == 0 and S('fx_post', 'dead') == 0 and T('fx_post')[0].startswith('Test failed') and near(nums(next((l for l in secs.get('fx_pre', []) if l.startswith('Storage rlk:death')), '9 9 9')), nums(P('fx_post', 'Mannequin', 0)) or [0.0, 0.0, 0.0], 0.3)
       and 'rlk_body' in (P('fx_post', 'Mannequin', 1) or '') and 'rlk_av' in (P('fx_post', 'Bot', 2) or ''), (secs.get('fx_pre'), secs.get('fx_post')))
    ck('a real /kill in the room: the sequence is dropped (dthP 0, no room entity), dead 1 by the old path', S('vk_pre', 'dthP') == 2 and S('vk', 'dthP') == 0 and S('vk', 'dead') == 1
       and T('vk')[0].startswith('Test failed'), (secs.get('vk_pre'), secs.get('vk')))
    ck('the respawn after it: alive, out of the room', S('vk_resp', 'dead') == 0 and S('vk_resp', 'dthP') == 0 and not near(nums(P('vk_resp', 'Bot', 1)), ROOM, 3.0), secs.get('vk_resp'))
    ck('a death signal on the vanilla death screen starts nothing (dthP 0, #dthOn 0, dead 1)', S('vk2', 'dthP') == 0 and S('vk2', 'dead') == 1
       and S('vk2', 'tmp', '#dthOn') in (0, None), secs.get('vk2'))

    # ---- developer mode
    ck('developer mode: no avatar, the player is the body', T('dev_pre')[-1].startswith('Test failed') and 'rlk_body' in (P('dev_pre', 'Bot', 2) or ''), secs.get('dev_pre'))
    at = [nums(l.split(' is ', 1)[1])[0] for l in secs.get('dev_t10', []) if ' attribute ' in l and ' is ' in l]
    ck('developer mode, T ~10: not killed, locked (movement speed 0, jump strength 0, knockback resistance 1)',
       S('dev_t10', 'dthP') == 1 and nums(P('dev_t10', 'Bot', 0)) == [1024.0] and len(at) == 3 and at[0] == 0 and at[1] == 0 and at[2] >= 1, (at, secs.get('dev_t10')))
    ck('developer mode: the room, the click interaction is there', S('dev_room', 'dthP') == 2 and near(nums(P('dev_room', 'Bot', 1)), ROOM)
       and T('dev_room')[-1].startswith('Test passed. Count: 1'), secs.get('dev_room'))
    at = [nums(l.split(' is ', 1)[1])[0] for l in secs.get('dev_back', []) if ' attribute ' in l and ' is ' in l]
    ck('developer mode: 돌아가기 through the interaction (#dthHov 2 -> alive, out of the room, the lock removed)', S('dev_hov2', 'tmp', '#dthHov') == 2 and S('dev_back', 'dthP') == 0
       and S('dev_back', 'dead') == 0 and not near(nums(P('dev_back', 'Bot', 1)), ROOM, 3.0) and len(at) == 2 and at[0] > 0 and at[1] > 0, (at, secs.get('dev_hov2'), secs.get('dev_back')))

    # ---- what the client was sent
    ev, mark = [], {}
    for l in bot.splitlines():
        p = l.split()
        if p[:1] == ['MARK']:
            mark[p[1]] = len(ev)
        elif p[:1] == ['PKT']:
            ev.append((int(p[1]), p[2], ' '.join(p[3:])))
    ck('the client never got a death screen in the sequences, only one for each of the two real /kill',
       not any(e[1] == 'DEATH_SCREEN' for e in ev[:mark.get('vkill', 0)]) and sum(1 for e in ev if e[1] == 'DEATH_SCREEN') == 2, [e for e in ev if e[1] == 'DEATH_SCREEN'])
    hp = [float(e[2]) for e in ev[mark.get('die', 0):mark.get('vkill', 0)] if e[1] == 'health']
    ck('the client\'s health never dropped to 0 in the sequence (set_health packets)', all(h > 0 for h in hp), hp)
    ck('the end: alive, no sequence (developer mode off again)', S('end', 'dead') == 0 and S('end', 'dthP') == 0, secs.get('end'))
    ck('the player left the game in the room (dthP 2) and came back: resolved to 돌아가기\'s result (alive, no sequence, no room entity, out of the room, the avatar the body)',
       S('q_pre', 'dthP') == 2 and S('relog', 'dthP') == 0 and S('relog', 'dead') == 0 and T('relog')[0].startswith('Test failed')
       and not near(nums(P('relog', 'Bot', 1)), ROOM, 3.0) and 'rlk_body' in (P('relog', 'Mannequin', 1) or ''), (secs.get('q_pre'), secs.get('relog')))
    seq = ev[mark.get('die', 0):mark.get('awaken', len(ev))]
    c0 = next((i for i, e in enumerate(seq) if e[1] == 'clear_titles'), None)
    print('   title packets of the first death (client tick relative to the clear at T 0):')
    rel = []
    if c0 is not None:
        t0 = seq[c0][0]
        rel = [(e[0] - t0, e[1], e[2]) for e in seq[c0:] if e[1] in ('clear_titles', 'title', 'times')]
        for e in rel:
            print(f'     +{e[0]:<4} {e[1]:<13} {e[2]}')
    fades = [e for e in rel if e[1] == 'title' and e[2].startswith('fade')]
    times = [e for e in rel if e[1] == 'times']
    huds = [e for e in rel if e[1] == 'title' and e[2].startswith('hud')]
    ck('T 0: the title slot is cleared; no crosshair title until the black has lifted (T 70)', c0 is not None and not [e for e in huds if e[0] < 68], huds[:3])
    ck('the fade: times 30 60 0 + the glyph at ~T 20, the holds times 0 26 0 + the glyph at ~T 50 and ~T 52, the lift times 0 0 12 alone at ~T 58',
       len(fades) == 3 and [e[2] for e in times[:4]] == ['30 60 0', '0 26 0', '0 26 0', '0 0 12'] and abs(times[0][0] - 20) <= 3 and abs(times[1][0] - 50) <= 3
       and abs(times[2][0] - 52) <= 3 and abs(times[3][0] - 58) <= 3 and abs(fades[0][0] - 20) <= 3, (fades, times[:5]))
    ck('the crosshair comes back after the lift (a hud title at ~T 70..80)', any(68 <= e[0] <= 84 for e in huds), huds[:3])
    bk = ev[mark.get('back', 0):mark.get('fix', len(ev))]
    bt = [e for e in bk if e[1] == 'times']
    bf = [e for e in bk if e[1] == 'title' and e[2].startswith('fade')]
    ck('돌아가기: times 10 40 0 + the glyph, then (12 ticks later) times 0 3 15 + the glyph', len(bf) >= 2 and [e[2] for e in bt[:2]] == ['10 40 0', '0 3 15']
       and 10 <= bt[1][0] - bt[0][0] <= 14, (bt[:4], bf[:3]))
    print(f'{N[0]} checks, {len(FAILS)} failed')
    print('REAL_DEATH: ' + ('ALL CHECKS PASSED' if not FAILS else f'{len(FAILS)} CHECK(S) FAILED'))
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    main()
