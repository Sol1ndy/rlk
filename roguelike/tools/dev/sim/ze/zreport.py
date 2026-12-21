#!/usr/bin/env python3
"""zreport.py <profile.json> [<after.json>]: the profile as Markdown (one table of scenarios, then the top lists)."""
import json
import sys

COLS = (('cmds', 'commands'), ('scans', 'unbounded @e'), ('visits', 'entities walked'), ('nbt_r', 'NBT reads'),
        ('nbt_w', 'NBT writes'), ('pnbt_r', 'player NBT reads'), ('macro', 'macro calls'), ('pkt', 'packet cmds'))


def table(res, other=None):
    print('| scenario | entities | ' + ' | '.join(c[1] for c in COLS) + ' | worst tick: commands · blocks · summons |')
    print('|---|---|' + '---|' * (len(COLS) + 1))
    for name, r in res.items():
        su = r['sum']
        cells = []
        for k, _ in COLS:
            v = f'{su[k]["avg"]:.0f}' if su[k]['avg'] >= 10 else f'{su[k]["avg"]:.1f}'
            if other and name in other:
                o = other[name]['sum'][k]['avg']
                v = (f'{o:.0f}' if o >= 10 else f'{o:.1f}') + ' → ' + v
            cells.append(v)
        w = su['cmds']['max']
        wtxt = f'{w} · {su["blocks"]["max"]} · {su["summon"]["max"]}'
        if other and name in other:
            wtxt = f'{other[name]["sum"]["cmds"]["max"]} → ' + wtxt
        print(f'| {name} | {su["ents"]} | ' + ' | '.join(cells) + f' | {wtxt} |')


def lists(res, top=12):
    for name, r in res.items():
        print(f'\n#### {name}' + (f' — {r["note"]}' if r.get('note') else ''))
        su = r['sum']
        print('per tick avg (max): ' + ', '.join(f'{k} {su[k]["avg"]:.1f} ({su[k]["max"]})' for k in su if k not in ('ticks', 'ents') and su[k]['max']))
        if 'engine_share' in r:
            print(f'engine share (outside the boss engine): {r["engine_share"]:.0f} commands a tick; module {r["module"]}')
        print('top functions, inclusive commands a tick (self): ' + '; '.join(f'`{f[4:]}` {a:.0f} ({b:.0f})' for f, a, b in r['top'][1:top + 1]))
        print('unbounded @e scans a tick by function: ' + '; '.join(f'`{f[4:]}` {v:.1f}' for f, v in r['scan_top']))
        print('entity NBT reads + writes a tick by function: ' + '; '.join(f'`{f[4:]}` {v:.1f}' for f, v in r['nbt_top']))
        print('packet-making commands a tick by function: ' + '; '.join(f'`{f[4:]}` {v:.1f}' for f, v in r['pkt_top']))
        w = r['worst']
        print(f'worst tick (#{w["tick"]}): {w["row"]}; top: ' + '; '.join(f'`{f[4:]}` {v}' for f, v in w['top'][1:9]))


if __name__ == '__main__':
    a = json.load(open(sys.argv[1]))['res']
    b = json.load(open(sys.argv[2]))['res'] if len(sys.argv) > 2 else None
    if b:
        table(b, a)
    else:
        table(a)
        lists(a)
