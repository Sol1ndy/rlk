#!/usr/bin/env python3
"""test_stray.py <roguelike>: a special item's entity on the ground (cleanup_grounditems -> items/ground_stray; the user 12-13d:
an item taken on the cursor and thrown, or the inventory closed, vanished).

Normal play: the inventory pass has already made the drop at the feet, the entity on the ground is a leftover copy -> killed, no
drop made here. Creative / developer mode: the inventory pass makes no drop -> the entity is turned into the pack's drop
(rlk_ditem, with its id) where it lies. Runs the whole rlk:tick on lane ZE's simulator."""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'ze'))
from zworld import new_world, pctx, body as zbody  # noqa: E402

DP = [a for a in sys.argv[1:] if not a.startswith('-')][0]
FAILS = []
N = [0]


def ck(name, ok, detail=''):
    N[0] += 1
    print(('ok  ' if ok else 'FAIL'), name, '' if ok else '| ' + str(detail)[:500])
    if not ok:
        FAILS.append(name)


def stray(s):
    return [e for e in s.ents if e.alive and e.etype == 'item' and 'rlk_gs_test' in e.tags]


def drops(s):
    return [e for e in s.ents if e.alive and 'rlk_ditem' in e.tags]


def throw(s, iid):
    x, y, z = s.player.pos
    e = s.add_ent('item', (x, y + 1, z + 1), (0.0, 0.0), ['rlk_gs_test'])
    e.nbt['Item'] = {'id': 'minecraft:iron_sword', 'count': 1, 'components': {'minecraft:custom_data': {'rlk': {'id': iid}}}}


def fake_give(s, iid):
    """The one-tick display copy /give leaves at the player (ItemEntity.makeFakeItem): not a thrown item."""
    x, y, z = s.player.pos
    e = s.add_ent('item', (x, y + 1, z), (0.0, 0.0), ['rlk_gs_test'])
    e.nbt['Item'] = {'id': 'minecraft:iron_sword', 'count': 1, 'components': {'minecraft:custom_data': {'rlk': {'id': iid}}}}
    e.nbt['PickupDelay'] = 32767
    e.nbt['Age'] = 5999


def main():
    for mode in ('normal', 'dev', 'creative'):
        s = new_world(DP)
        for _ in range(5):
            s.tick()
        iid = next(iter(s.storage['rlk:items']['registry']))
        if mode == 'dev':
            s.setsc(('e', s.player.id), 'devMode', 1)
        if mode == 'creative':
            s.player.gamemode = 'creative'
        s.storage['rlk:pinv']['order'] = [iid, 'zz_other', iid]
        body = zbody(s)
        d0 = len(drops(s))
        throw(s, iid)
        ck(f'{mode}: the thrown entity is there before the tick', len(stray(s)) == 1, len(stray(s)))
        if mode != 'normal':
            # the inventory pass is not the subject here: one cleanup call, so that the order list is read as ground_stray left it
            s.call('rlk:cleanup_grounditems', pctx(s))
        else:
            s.tick()
            s.tick()
        new = drops(s)[d0:]
        order = list(s.storage['rlk:pinv'].get('order', []))
        if mode == 'normal':
            ck('normal: the leftover copy is killed and no drop is made here (the inventory pass makes it)', not stray(s) and not new, (len(stray(s)), len(new)))
        else:
            ck(f'{mode}: the entity is gone and one drop of the same item ({iid}) is made', not stray(s) and len(new) == 1
               and iid in str(new[0].nbt.get('Item')), (len(stray(s)), [str(e.nbt.get('Item'))[:120] for e in new]))
            if new and body is not None:
                dx, dz = new[0].pos[0] - body.pos[0], new[0].pos[2] - body.pos[2]
                ck(f'{mode}: the drop lies at the body, not where the entity was thrown', abs(dx) < 0.01 and abs(dz) < 0.01, (new[0].pos, body.pos))
            else:
                ck(f'{mode}: there is a body to drop at', False, body)
        if mode == 'dev':
            ck('dev: one entry of that id leaves the held list (dev/off would otherwise drop a second one)', order == ['zz_other', iid], order)
        if mode == 'creative':
            ck('creative: the held list is left alone here (order_keep has already taken the entry out)', order == [iid, 'zz_other', iid], order)
        if mode != 'normal':
            d1, o1 = len(drops(s)), list(s.storage['rlk:pinv'].get('order', []))
            fake_give(s, iid)
            s.call('rlk:cleanup_grounditems', pctx(s))
            ck(f'{mode}: the display copy of /give (pickup delay 32767) is removed and makes no drop, the held list is untouched',
               not stray(s) and len(drops(s)) == d1 and list(s.storage['rlk:pinv'].get('order', [])) == o1, (len(stray(s)), len(drops(s)) - d1))
    print(f'{N[0]} checks, {len(FAILS)} failed')
    print('TEST_STRAY: ALL CHECKS PASSED' if not FAILS else f'TEST_STRAY: {len(FAILS)} CHECK(S) FAILED')
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    main()
