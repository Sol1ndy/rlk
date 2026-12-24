"""What a cut of hers lights up: the pool of light on the ground under it, its petals, and her own body, which turns into light in the
strong attacks (phase 1) and while she cuts in phase 2. Called by p1.trail_of (every pattern of p1.py and MX / NB / Q) and by the
gauntlets' Walk (p_ghost.py). Nothing here comes before the tick of its hit: light never shows where a cut will land.

The colours of the body are the rig's forms (api.FORM_TINT, look/form/<v>). The pool is the kit's preset `light` {r, c} (r tenths of a block;
c 1 a cut, 2 a great one, 3 phase 2; 4 a perfect parry: player/def/par3_go calls it), the petals `cut_petals`, the glow behind her `halo`."""
from . import api
from . import blade as B
from . import s3lib as S

OBJ, CY, GHOST = api.OBJ, api.CY, api.TAGS['ghost']
LIGHT_H = getattr(api, 'MARK_H', 0.62)       # blocks over the floor the pool lies at: on the reeds, as every mark on the ground
P1 = f'if score #ph {OBJ} matches {api.PH["p1"]}'
P2 = f'unless score #ph {OBJ} matches {api.PH["p1"]}'
AHEAD = 1.5                                  # the pool's middle: so far before her ...
ROUND = ('rings', 'a9', ('d4', 0), ('mx', 1))        # ... under her where the cut goes all round her ...
AT_LOCK = (('mx', 0), 'nb', ('q', 0), ('q', 2), ('q', 3))      # ... or on the locked spot the hit lands on
BIG = ('a9', 'a10', 'hcut', 'kcut', 'ult')   # the great attacks: a hotter light (c 2)
POOL = 1.1                                   # its radius: this many times the reach of the blade's light (blade.RADIUS)
POOL_R = {                                   # (blocks) where that says nothing, or something else is wanted
    # the blue dash
    'blue': 3.0,
    # the three crescents, the hanging moons
    ('tri', 0): 2.6, 'nb': 3.6,
    # the grab
    ('q', 0): 3.0, ('q', 3): 3.4,
}
LOW = {'rings': 0.30, 'mx': 0.30}            # blocks over the floor in the place of LIGHT_H: these cuts mow the reeds

# her body as light: (from tick, to tick, form); it is her own again at `to`. In phase 2 a hit inside a window blazes up (ghost_cut).
BODY_P1 = {
    # the golden burst and the golden plunge
    'a9': [(8, 16, 'gold'), (18, 28, 'pink')], 'a10': [(10, 22, 'gold')],
    # the golden dashes
    'hcut': [(5, 8, 'pink'), (8, 9, 'fade1'), (9, 10, 'fade2'), (10, 19, 'gone'), (19, 21, 'ghost_cut'), (21, 30, 'pink')],
    'kcut': [(3, 10, 'gold'), (10, 17, 'pink'), (17, 23, 'ghost_cut')],
    # the turning rings, the three crescents
    'rings': [(8, 50, 'pink')], 'tri': [(32, 37, 'deep'), (37, 66, 'pink')],
    # the great attack
    'ult': [(40, 47, 'pink'), (47, 56, 'ghost')],
}
BODY_P2 = {
    # the golden burst and the golden plunge
    'a9': [(18, 28, 'ghost')], 'a10': [(10, 22, 'gold')],
    # the golden dashes
    'hcut': [(5, 8, 'ghost'), (8, 9, 'fade1'), (9, 10, 'fade2'), (10, 19, 'gone'), (19, 21, 'ghost_cut'), (21, 31, 'ghost')],
    'kcut': [(3, 10, 'gold'), (10, 23, 'ghost')],
    # the turning rings, the three crescents, the violet cross, the hanging moons
    'rings': [(8, 60, 'ghost')], 'tri': [(32, 37, 'deep'), (37, 66, 'ghost')],
    'mx': [(14, 19, 'ghost'), (26, 32, 'ghost')], 'nb': [(8, 45, 'ghost')],
    # the great attack
    'ult': [(20, 24, 'ghost'), (26, 37, 'ghost'), (44, 56, 'ghost')],
}
CUT_LIGHT = (1, 2)                           # ghost_cut from a hit - 1 to a hit + 2


def _of(tab, key, idx):
    return next((k for k in tab if k == key or k == (key, idx)), None)


def form(v, cond=''):
    """the line that gives her the form v (the ghost of the gauntlets keeps its own)"""
    return f'execute {cond + " " if cond else ""}unless entity @s[tag={GHOST}] run {api.rig(f"look/form/{v}")}'


def body(pb, key, hits):
    """her body's light in the pattern key (BODY_P1 / BODY_P2) as lines of pb; its cancel puts it out (its end: blade.end_lines)."""
    for tab, cond, ph in ((BODY_P1, P1, 1), (BODY_P2, P2, 2)):
        look = {}
        for a, b, v in tab.get(key, ()):
            look.update(dict.fromkeys(range(a, b), v))
        if ph == 2:
            for h in {x[0] for x in hits}:
                look.update({t: 'ghost_cut' for t in range(h - CUT_LIGHT[0], h + CUT_LIGHT[1]) if t in look})
        for t in sorted(set(look) | {t + 1 for t in look}):
            v = look.get(t, 'normal')
            if v != look.get(t - 1, 'normal'):
                pb.at(t, form(v, cond))
    if key in BODY_P1 or key in BODY_P2:
        pb.cancel_lines.append(S.gate(f'as {S.BODY}', B.FORM_OFF))


def ground(r, c, pos=S.AT_BODY, h=LIGHT_H):
    """the lines of a pool of light (r blocks) on the ground under pos"""
    return S.fx('light', pos=f'{pos} positioned ~ {S.num(CY + h, 2)} ~', r=round(10 * r), c=c)


def hit_lights(at, key, hits, cond=None):
    """at(tick, lines): the pool of light and the petals of every hit (rows of blade.pattern_hits)."""
    done = set()
    for h, _sw, _col, _name, idx, *_ in hits:
        if h in done:
            continue
        done.add(h)
        k = _of(POOL_R, key, idx)
        r = POOL_R[k] if k else (B.RADIUS.get((key, idx), B.RADIUS.get(key)) or 3.0) * POOL
        if _of(AT_LOCK, key, idx):
            pos = f'at {S.LOCK_M}'
        else:
            pos = S.AT_BODY + ('' if _of(ROUND, key, idx) else f' positioned ^ ^ ^{AHEAD}')
        big = key in BIG
        low = LOW.get(key, LIGHT_H)
        lines = ground(r, 2, pos, low) if big else [S.gate(P1, x) for x in ground(r, 1, pos, low)] + [S.gate(P2, x) for x in ground(r, 3, pos, low)]
        lines += S.fx('cut_petals', pos=f'{pos} positioned ~ ~1.1 ~')
        at(h, [S.gate(cond, x) for x in lines] if cond else lines)
