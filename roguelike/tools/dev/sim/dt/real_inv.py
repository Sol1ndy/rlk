#!/usr/bin/env python3
"""real_inv.py <roguelike>: the inventory's "a click throws the item away" on the REAL 26.3 server (12-13d), played by the headless
protocol player of tools/dev/prof with real_death.py's launcher.

    RLK_DEV=<dev folder> python3 tools/dev/sim/dt/real_inv.py .          (from the datapack root; about 1 minute)

The headless player cannot click a container slot, so a click is played with item commands in one tick (slot -> cursor, slot
emptied: the server state a pick-up click leaves) and a throw with an item entity that carries the slot's stack. What it shows:
  - normal play: a clicked item becomes the pack's drop at the body and the cursor is emptied; a locked slot's barrier on the
    cursor is removed and the slot gets its barrier back; a thrown item leaves exactly one drop
  - creative: the click makes no drop (the cursor is the client's); the thrown stack becomes one drop instead of vanishing
  - developer mode: the click stays on the cursor (slots are free); the thrown stack becomes one drop and leaves the held
    list, so that turning developer mode off does not make a second drop
It cannot show: what a real client's creative inventory does with its own cursor (closing the screen discards it: no packet).
"""
import importlib.util
import os
import subprocess
import sys
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
DP = Path([a for a in sys.argv[1:] if not a.startswith('--')][0]).resolve()
DEV = Path(os.environ.get('RLK_DEV') or sys.exit('set RLK_DEV to the dev folder (README 0-8)'))
_argv, sys.argv = sys.argv, [sys.argv[0], str(DP)]
_spec = importlib.util.spec_from_file_location('real_death', HERE / 'real_death.py')
rd = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(rd)
sys.argv = _argv

ITEM = 'sealed_sword'
Q = ['data get storage rlk:pinv order',                                                             # 0  (not a Test line)
     'execute if items entity Bot player.cursor *',                                                 # T0 cursor
     'execute if items entity Bot inventory.* *[minecraft:custom_data~{rlk:{}}]',                   # T1 special items held
     'execute if items entity Bot inventory.* *[minecraft:custom_data~{rlk_lock:1b}]',              # T2 locked slots
     'execute if entity @e[type=minecraft:item,tag=rlk_ditem]',                                     # T3 drops
     'execute if entity @e[type=minecraft:item]']                                                   # T4 item entities
CLICK = lambda slot: ['con item replace entity Bot player.cursor from entity Bot ' + slot, 'con item replace entity Bot ' + slot + ' with air']  # noqa: E731
THROW = ['con execute at Bot run summon minecraft:item ~ ~1 ~ {Tags:["rlk_inv_t"],PickupDelay:40s,Item:{id:"minecraft:stone",count:1}}',
         'con data modify entity @e[tag=rlk_inv_t,limit=1] Item set from entity Bot Inventory[{Slot:18b}]', 'con item replace entity Bot inventory.9 with air']
GIVE = ['con kill @e[type=minecraft:item]', 'con execute as Bot at @s run function rlk:items/give {id:"%s"}' % ITEM, 'wait 20']


def script():
    L = ['itype 70', 'wait 40', 'respawn', 'wait 90', 'con kill @e[tag=rlk_mob]', 'con kill @e[type=minecraft:item]', 'con gamemode survival Bot',
         'con execute as Bot run function rlk:dev/off', 'con execute as Bot at @s run function rlk:fix', 'wait 100', 'con clear Bot',
         'con data modify storage rlk:pinv order set value []', 'wait 30']
    L += GIVE + rd.sec('n0', Q) + CLICK('inventory.9') + ['wait 6'] + rd.sec('n1', Q)
    L += CLICK('inventory.26') + ['wait 6'] + rd.sec('k1', Q)
    L += GIVE + THROW + ['wait 6'] + rd.sec('nt', Q)
    L += GIVE + ['con gamemode creative Bot', 'wait 5', 'con item replace entity Bot inventory.9 with air', 'wait 6'] + rd.sec('c1', Q)
    L += GIVE + THROW + ['wait 6'] + rd.sec('ct', Q) + ['con gamemode survival Bot', 'wait 10']
    L += GIVE + ['con execute as Bot run function rlk:dev/on', 'wait 5'] + CLICK('inventory.9') + ['wait 6'] + rd.sec('d1', Q)
    L += ['con item replace entity Bot inventory.9 from entity Bot player.cursor', 'con item replace entity Bot player.cursor with air', 'wait 3'] + THROW + ['wait 6'] + rd.sec('dt', Q)
    L += ['con execute as Bot run function rlk:dev/off', 'wait 10'] + rd.sec('d2', Q) + ['con kill @e[type=minecraft:item]', 'quit']
    return '\n'.join(L) + '\n'


def main():
    sp = DEV / 'inv_script.txt'
    sp.write_text(script(), encoding='utf-8')
    bp = DEV / 'inv_bot.py'
    bp.write_text(rd.bot_source(), encoding='utf-8')
    env = dict(rd.ENV, RLK_DEV=str(DEV), PROF_MAX='600')
    print(subprocess.run(['bash', str(rd.PROF / 'srv.sh'), 'start', str(DP)], env=env, capture_output=True, text=True).stdout.strip(), flush=True)
    try:
        r = subprocess.run([sys.executable, str(bp), '25565', 'Bot', str(sp), str(DEV / 'inv_st.json')], env=env, capture_output=True, text=True, timeout=300)
        time.sleep(2)
    finally:
        subprocess.run(['bash', str(rd.PROF / 'srv.sh'), 'stop'], env=env, capture_output=True, text=True)
    (DEV / 'inv_bot.log').write_text(r.stdout + r.stderr, encoding='utf-8')
    secs = rd.parse((DEV / 'mcprof/run.log').read_text(encoding='utf-8', errors='replace'))

    def st(label):
        ls = secs.get(label, [])
        t = [0 if l == 'Test failed' else int(l.rsplit(' ', 1)[1]) for l in ls if l.startswith('Test ')]
        order = next((l.split('contents: ', 1)[1] for l in ls if l.startswith('Storage rlk:pinv')), None)
        return (order, t)

    ck = rd.ck
    ck('the session reached its end', 'd2' in secs and 'DISCONNECT' not in r.stdout, r.stdout[-300:])
    ck('normal: the item is held, in the list, nothing on the ground', st('n0') == (f'["{ITEM}"]', [0, 1, 9, 0, 0]), st('n0'))
    ck('normal: a click = the item becomes one drop, the cursor is empty, the list is empty', st('n1') == ('[]', [0, 0, 9, 1, 1]), st('n1'))
    ck('normal: a locked slot\'s barrier on the cursor is removed and the slot has its barrier again', st('k1')[1][:3] == [0, 0, 9], st('k1'))
    ck('normal: a thrown item leaves exactly one drop (the inventory pass makes it, the thrown copy is removed)', st('nt') == ('[]', [0, 0, 9, 1, 1]), st('nt'))
    ck('creative: a click makes no drop and takes the item out of the list (the cursor is the client\'s)', st('c1') == ('[]', [0, 0, 9, 0, 0]), st('c1'))
    ck('creative: a thrown item becomes one drop instead of vanishing', st('ct') == ('[]', [0, 0, 9, 1, 1]), st('ct'))
    ck('developer mode: a click stays on the cursor, nothing is dropped, the list keeps the item', st('d1') == (f'["{ITEM}"]', [1, 0, 9, 0, 0]), st('d1'))
    ck('developer mode: a thrown item becomes one drop and leaves the list', st('dt') == ('[]', [0, 0, 9, 1, 1]), st('dt'))
    ck('developer mode off: still one drop (no second one from the inventory pass)', st('d2') == ('[]', [0, 0, 9, 1, 1]), st('d2'))
    print(f'{rd.N[0]} checks, {len(rd.FAILS)} failed')
    sys.exit(1 if rd.FAILS else 0)


if __name__ == '__main__':
    main()
