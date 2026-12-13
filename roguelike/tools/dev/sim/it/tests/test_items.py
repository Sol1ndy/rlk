#!/usr/bin/env python3
"""test_items.py — items and engravings: the effect the player is told about = the effect the code applies (round Z, lane ZI).

    python3 test_items.py [<roguelike dir>] [-j N] [--only id,id] [--base <roguelike dir of the tree before the round>]
    (run from a copy outside the datapack, sim README 1)

Everything runs on the real datapack functions (lib/itsim.py + lib/drive.py: the real rlk:load, player/tick, combat/apply,
the item and engraving hooks; no stub list except the HUD / hotbar functions named in STUB below).

  T  text mirrors: items.md = the in-game tooltip at ★★★ for every item; engravings.md = the in-game tier text
  S  static rules
     S1 every number placeholder of a tooltip is a constant of that item's tune table, and item code reads it
     S2 every score an item / engraving function reads is written somewhere (a misspelt constant = an effect that never fires)
     S3 no negative literal in scoreboard add / remove
     S4 a shot trail aims at a chosen target (the target is tagged before rlk_abt is taken from it)
     S5 a tooltip number in seconds is a constant the code uses as ticks (timer, lifetime, game-time stamp, interval)
     S6 the sleep gate of the item tick (items/hook/tick_player -> tick_full): every start of a gated timer is preceded
        by its wake line; the idle path is a sub-sequence of the full path; the queued flags wake; every entity
        items/hook/tick_world ticks is created with the common tag rlk_ie
  E  engravings: every number of a tier text = the constant the code uses (table below); item-effect damage and the
     engravings that depend on it (coop adds, tide / vajra do not), through the real combat/apply
  D  per item (95), one scripted fight through the game's entry points:
     D1 each "<stat>의 N%" number of the tooltip = a value the item's own code produced (damage, heal, shield, contract,
        health paid, damage added to a hit)
     D2 every damage instance an item function deals carries the item-effect marker (#sub itv 1) and is not skill damage
     D3 after the item leaves the inventory and its timers run out: no sidebar line, no item entity, the stats are
        back to what they were, the item tick sleeps
     D4 no interpreter error inside an item / engraving function
  G  the sleep gate is invisible: the same script with the gates forced open (= the ungated hooks) gives the same
     state tick for tick (scores, storage rlk:pinv, entities), for every item alone and for two loadouts
  B  (with --base) the same script on the tree before the round gives the same state tick for tick, minus the wake
     counter #itAw, the gourd's wake scratch #gourdW and the tag rlk_ie; the fights the effect fixes change are named in
     BASE_DIFF / BASE_IGNORE
  $  commands per tick of the item hooks, idle (printed; bound asserted)
"""
import collections
import multiprocessing
import re
import sys
import threading
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'lib'))
import itsim  # noqa: E402
from itsim import C0, ck, summary, render, tk_consts  # noqa: E402
from drive import World  # noqa: E402
from mcsim import Ctx  # noqa: E402

ARGS = [a for a in sys.argv[1:] if not a.startswith('-')]
DP = Path(ARGS[0]).resolve() if ARGS else HERE.parents[4]
FN = DP / 'data/rlk/function'
JOBS = int(sys.argv[sys.argv.index('-j') + 1]) if '-j' in sys.argv else 4
ONLY = sys.argv[sys.argv.index('--only') + 1].split(',') if '--only' in sys.argv else None
BASE = Path(sys.argv[sys.argv.index('--base') + 1]).resolve() if '--base' in sys.argv else None

# HUD / hotbar / level-bar upkeep of player/tick: no item or engraving state in them, a third of the tick's commands
STUB = {'rlk:player/hotbar/tick', 'rlk:player/update_item', 'rlk:player/level/bar', 'rlk:player/hud/tick',
        'rlk:lvup/tick', 'rlk:view/shield_fx', 'rlk:char/motion/tick', 'rlk:player/hunger', 'rlk:invd/tick'}
LEVEL = 400                      # big stats: one percent of a coefficient is several points of damage
ITEM_ENT = ('rlk_ie', 'rlk_eye', 'rlk_salon', 'rlk_salonP', 'rlk_salonPv', 'rlk_raven', 'rlk_decoy', 'rlk_kslash')
STATS = ('atk', 'maxHealth', 'def', 'critChance', 'critDamage', 'elemMastery', 'moveSpeed', 'atkSpeed',
         'energyRecharge', 'physBonus', 'pyroBonus', 'hydroBonus', 'electroBonus', 'cryoBonus', 'geoBonus',
         'anemoBonus', 'dendroBonus')
LOADOUTS = {
    'late18': ['sword_hwamu', 'demonomicon', 'sword_kirion', 'crimson_moon', 'mech_heart', 'pain_despair',
               'source_samples', 'stormy_eye', 'moon_chalice', 'ember_oath', 'night_stars', 'ice_quill', 'salon_invite',
               'sealed_sword', 'star_wisp', 'maple_leaf', 'old_slate', 'lucky_coin'],
    'mid9': ['life_gourd', 'lifeline', 'forbidden_book', 'tailor_doll', 'banner', 'general_banner', 'talisman',
             'lion_mane', 'water_lily'],
}

# B (--base <tree before round Z>): the fights whose state differs from the base tree on purpose (the effect fixes)
BASE_DIFF = {
    'talisman': 'a burst hit no longer marks the enemy (the text: elemental skill)',
    'mid9': 'holds the talisman',
}
# B: scratch registers the effect fixes touch on purpose. #bi eng = the loop counter of the shot trail (items/fx/trail),
# which is drawn now that the target is chosen before the trail is aimed
SHOT = {('#bi', 'eng')}
BASE_IGNORE = {'night_stars': SHOT, 'tailor_doll': SHOT, 'lumidouce_case': SHOT, 'sesshou_sakura': SHOT, 'salon_invite': SHOT,
               'late18': SHOT, 'mid9': SHOT}

# D1: tooltip numbers the scripted fight cannot produce, each with the reason (they stay covered by S1 / S5)
WAIVE = {
}

# E: (engraving, text fragment of engravings.md / the game, [(constant, objective, value)])
ENG = [
    ('guard', '방어력 +20%', [('#es_guard2', 'tmp', 20)]),
    ('guard', '피해를 100만큼 대신 막아 주는', [('#guardAmt', 'tmp', 100)]),
    ('guard', '주는 피해가 20% 증가한다', [('#guardDmg', 'tmp', 20)]),
    ('guard', '15초 뒤에 다시 생긴다', [('#guardCdT', 'tmp', 300)]),
    ('elemental', '공격력 +10%', [('#es_elemental2', 'tmp', 10)]),
    ('elemental', '(최대 4개)', [('#abyssMax', 'tmp', 4)]),
    ('unyielding', '방어력 +10%', [('#es_unyielding2', 'tmp', 10)]),
    ('unyielding', '최대 체력의 40% 미만이면', [('#unyHp', 'tmp', 40)]),
    ('unyielding', '주는 피해가 40% 증가한다', [('#unyDmg', 'tmp', 40)]),
    ('amplify', '원소 마스터리 +150', [('#es_amplify2', 'tmp', 150)]),
    ('amplify', '주는 피해가 30% 증가한다', [('#ampRx', 'tmp', 30)]),
    ('emblem', '원소 충전 효율 +35%', [('#es_emblem2', 'tmp', 35)]),
    ('emblem', '원소 충전 효율의 25%만큼', [('#emblemPct', 'tmp', 25)]),
    ('emblem', '(최대 75%)', [('#emblemMax', 'tmp', 75)]),
    ('cycle', '재사용 대기 -15%', [('#cycleCd', 'tmp', 15)]),
    ('cycle', '0.5초 줄어든다', [('#cycleCut', 'tmp', 10)]),
    ('keen', '치명타 확률 +8%', [('#es_keen2', 'tmp', 8)]),
    ('keen', '치명타 피해 +30%', [('#es_keen4', 'tmp', 30)]),
    ('keen', '(쿨타임 4초)', [('#keenCdT', 'tmp', 80)]),
    ('dash', '이동 속도 +5%', [('#es_dash1', 'tmp', 5)]),
    ('dash', '닷지 재사용 대기 -20%', [('#dashEngSpd', 'tmp', 20)]),
    ('frost', '얼음 원소 피해 보너스 +15%', [('#frostDmg', 'tmp', 15)]),
    ('frost', '치명타 확률 +40%', [('#frostCrit', 'tmp', 40)]),
    ('execute', '공격력 +10%', [('#es_execute2', 'tmp', 10)]),
    ('execute', '체력이 30% 이하인 적에게', [('#execHp', 'tmp', 30)]),
    ('execute', '주는 피해가 40% 증가한다', [('#execDmg', 'tmp', 40)]),
    ('treasure', '골드 획득 +20%', [('#treasureGold', 'tmp', 20)]),
    ('treasure', '가진 골드 100당 공격력 +1% (최대 30%)', [('#treasurePer', 'tmp', 100), ('#treasureMax', 'tmp', 30)]),
    ('flurry', '공격 속도 +10%', [('#es_flurry2', 'tmp', 10)]),
    ('flurry', '추가타 피해: 공격력의 40%', [('#flurryCoef', 'tmp', 40)]),
    ('thunder', '반응 피해 +30%', [('#thunderDmg', 'tmp', 30)]),
    ('thunder', '1초 줄어든다. (쿨타임 0.8초)', [('#thunderCut', 'tmp', 20), ('#thunderIcd', 'tmp', 16)]),
    ('petra', '결정 방어막량 +30%', [('#petraShield', 'tmp', 30)]),
    ('petra', '결정 방어막을 얻으면 10초 동안', [('#petraDur', 'tmp', 200)]),
    ('petra', '그 원소의 피해 보너스 +25%', [('#petraDmg', 'tmp', 25)]),
    ('berserk', '공격력 +12%', [('#es_berserk2', 'tmp', 12)]),
    ('berserk', '주는 피해 +25%, 받는 피해 +20%', [('#berDmg', 'tmp', 25), ('#berTaken', 'tmp', 20)]),
    ('berserk', '3초 동안 공격 속도 +30%', [('#berT', 'tmp', 60), ('#berSpd', 'tmp', 30)]),
    ('tide', '최대 체력 +15%', [('#es_tide2', 'tmp', 15)]),
    ('tide', '최대 체력의 3%가 더해진다', [('#tidePm', 'tmp', 30)]),
    ('vajra', '방어력 +12%', [('#es_vajra2', 'tmp', 12)]),
    ('vajra', '방어력의 20%가 더해진다', [('#vajraPm', 'tmp', 200)]),
    ('chain', '원소전투 스킬·원소폭발 피해 +15%', [('#chainSkill', 'tmp', 15)]),
    ('chain', '6초 동안 기본 공격 피해가 30% 증가한다', [('#chainDur', 'tmp', 120), ('#chainBasic', 'tmp', 30)]),
    ('erode', '원소 마스터리 +80', [('#es_erode2', 'tmp', 80)]),
    ('erode', '8초 동안', [('#erodeDur', 'tmp', 160)]),
    ('erode', '받는 피해가 20% 증가한다', [('#erodeDmg', 'tmp', 20)]),
    ('lunar', '격변 반응 피해 +20%', [('#lunarDmg', 'tmp', 20)]),
    ('coop', '아이템 효과로 주는 피해 +25%', [('#coopDmg', 'tmp', 25)]),
    ('coop', '5초 동안', [('#coopDur', 'tmp', 100)]),
    ('coop', '공격력이 15% 증가한다', [('#coopAtk', 'tmp', 15)]),
    ('spirit', '원소폭발 피해 +20%', [('#spiritBurst', 'tmp', 20)]),
    ('spirit', '원소폭발을 쓴 뒤 10초 동안', [('#spiritDur', 'tmp', 200)]),
    ('spirit', '공격력이 25% 증가한다', [('#spiritAtk', 'tmp', 25)]),
    ('pact', '생명의 계약이 있는 동안 공격력 +18%', [('#pactAtk', 'tmp', 18)]),
    ('pact', '8초 동안', [('#pactDur', 'tmp', 160)]),
    ('pact', '주는 피해가 25% 증가한다', [('#pactDmg', 'tmp', 25)]),
    ('fullmoon', '달 반응 피해 +15%', [('#fmDmg', 'tmp', 15)]),
    ('fullmoon', '달 반응이 일어나면 8초 동안', [('#fmDur', 'tmp', 160)]),
    ('fullmoon', '원소 마스터리가 80 증가한다', [('#fmEm', 'tmp', 80)]),
]


def world(awake=False, seed=7, dp=None):
    w = World(dp or DP, seed=seed, awake=awake)
    w.s.stub |= STUB
    w.setp('level', LEVEL)
    w.setp('base_critChance', -100000)          # no critical hits: a damage number is its coefficient
    w.tick(4)
    return w


def item_sidebars():
    out = set()
    for p in (FN / 'items').rglob('*.mcfunction'):
        out |= set(re.findall(r'scoreboard players (?:operation|display name|reset) (\S+) stacks', p.read_text(encoding='utf-8')))
    return out


def lane_fn(fid):
    return fid.startswith(('rlk:items/', 'rlk:engravings/', 'rlk:lvup/', 'rlk:ench/', 'rlk:bal/'))


# ---------------------------------------------------------------------------------------------- the scripted fight
def idle(w, plan, key, cap=640):
    """Tick until the item tick sleeps (3 quiet ticks). The count is taken from `plan` when it is there (the replay)."""
    if key in plan:
        w.tick(plan[key])
        return
    n = quiet = 0
    while n < cap and quiet < 3:
        w.tick()
        n += 1
        quiet = quiet + 1 if w.sc('#itAw', 'itv') <= 0 else 0
    plan[key] = n


def fight(w, items, plan, obs=None):
    """One scripted fight with `items` held. plan: idle lengths (filled on the first run, replayed on the second).
    obs (first run only): dict filled with what D1-D3 look at."""
    s = w.s
    w.mob()
    w.mob(pos=(2.0, 64.0, 3.0))
    base = {k: w.psc(k) for k in STATS}
    for i in items:
        w.give(i)
    w.tick(3)
    k0 = w.mark()
    for i in items:
        if i in EXTRA:
            EXTRA[i](w)
    for rep in range(2):
        w.basic(); w.tick(3)
        w.basic(); w.tick(4)
        w.cast_skill(); w.tick(2)
        w.hit(200, 2); w.tick(3)
        w.hit(150, 1); w.tick(3)
        w.basic(); w.tick(2)
        w.dash(); w.tick(3)
        w.hurt(3000); w.tick(4)
        w.cast_burst(); w.hit(400, 3, burst=True); w.tick(5)
        for el in (7, 1, 3, 6, 5, 4, 6):                 # dendro, pyro (burning), electro, anemo (swirl), geo, cryo, anemo
            w.hit(100, el); w.tick(2)
        w.heal(500); w.tick(3)
        w.mob(hp=1, pos=(-1.0, 64.0, 2.0)); w.basic(); w.tick(3)
        for _ in range(4):
            w.basic(); w.tick(3)
        s.setsc('#bolPct', 'tmp', 20); s.call('rlk:player/bol/add_pct', w.pc()); w.tick(3)
        w.hit(120, 2); w.tick(2)
        w.heal(10 ** 7); w.tick(4)
        w.tick(45)
    idle(w, plan, 'i1')
    if obs is not None:
        obs['log'] = list(s.log[k0:])
    w.basic(); w.cast_skill(); w.hit(200, 2); w.cast_burst(); w.hit(300, 3, burst=True); w.tick(7)
    for i in items:
        w.take(i)
    w.tick(6)
    idle(w, plan, 'i2')
    left = lambda: sorted({t for e in s.ents if any(x in ITEM_ENT for x in e.tags) for t in e.tags})   # noqa: E731
    if 'e2' in plan:
        w.tick(plan['e2'])
    else:                                                # summoned things live out their own time (not the item tick's)
        n = 0
        while left() and n < 900:                        # the longest: a sesshou sakura tree, 40 seconds
            w.tick()
            n += 1
        plan['e2'] = n
    idle(w, plan, 'i2b')                                 # what such a thing started when it ended (a buff) runs out too
    if obs is not None:
        obs['left'] = [i for i in items if w.count(i)]
        obs['side'] = sorted(h for (h, o) in s.scores if o == 'stacks' and s.scores[(h, o)] is not None and h in obs['sidebars'])
        obs['ents'] = left()
        obs['asleep'] = w.sc('#itAw', 'itv') <= 0
        obs['stats'] = {k: (base[k], w.psc(k)) for k in STATS if base[k] != w.psc(k)}
    for i in items:
        w.give(i)
    w.tick(4)
    w.cast_skill(); w.hit(200, 1); w.basic(); w.tick(5)
    s.call('rlk:player/reset_stacks', w.pc())            # a run reset in mid-effect (player/reset_one: then the scan)
    s.call('rlk:items/equip_scan', w.pc())
    w.tick(5)
    idle(w, plan, 'i3')
    for i in items:
        w.set_star(i, 0)                                 # the enhancement stage changes the constants
    w.cast_skill(); w.hit(200, 2); w.basic(); w.cast_burst(); w.hit(300, 3, burst=True); w.tick(6)
    idle(w, plan, 'i4')
    w.tick(10)


def x_demonomicon(w):
    """The three magics (the game rolls one of them per activation): each one for a second."""
    for t in (1, 2, 3):
        w.setp('demonoType', t)
        w.setp('demonoBuff', 21)
        w.s.setsc('#itAw', 'itv', max(w.sc('#itAw', 'itv'), 21))
        w.tick(24)


def x_salon(w):
    """The salon members with the player's health at or under half: the plain hit (no health paid, no bonus)."""
    w.cast_skill()
    w.tick(2)
    w.setp('curHealth', w.psc('maxHealth') * 2 // 5)
    w.tick(64)
    w.heal(10 ** 7)


def x_case(w):
    """The perfume case next to an enemy that carries the fire element (the doubled hit)."""
    s = w.s
    w.cast_skill()
    w.tick(2)
    for m in w.mobs:
        s.call('rlk:element/clear', Ctx(m, tuple(m.pos), tuple(m.rot)))
    w.hit(100, 1)                                        # a fire element skill hit on a clean enemy: fire attached
    w.tick(45)
    for m in w.mobs:
        s.call('rlk:element/clear', Ctx(m, tuple(m.pos), tuple(m.rot)))


def x_barrier(w):
    """Basic attack hits until the shield stands at its limit (the fight's own hits never get there: it takes damage)."""
    for _ in range(9):
        w.basic()
        w.tick(w.sc('#barCdT') + 1)


EXTRA = {'demonomicon': x_demonomicon, 'salon_invite': x_salon, 'lumidouce_case': x_case, 'blazing_barrier': x_barrier}

STAT_KR = {'공격력': 'atk', '최대 체력': 'maxHealth', '방어력': 'def', '원소 마스터리': 'elemMastery', '현재 체력': 'curHealth'}
PART = re.compile(r'(공격력|최대 체력|방어력|원소 마스터리|현재 체력)의 (\d+(?:\.\d+)?)%')


def tip_numbers(tip):
    """[(line, [(stat, N), ...])] for every '<label>: ... <stat>의 N% ...' value line of a tooltip."""
    out = []
    for l in tip[1:]:
        if ': ' not in l:
            continue
        parts = [(STAT_KR[a], float(b)) for a, b in PART.findall(l.split(': ', 1)[1])]
        if parts:
            out.append((l, parts))
    return out


def produced(ev, parts):
    """Does the logged value of one event equal Σ stat × N% with the stats of that moment (±1 for a halved hit)?"""
    lo = hi = 0
    for st, n in parts:
        a = ev[st] * round(n * 10) // 1000
        lo += a
        hi += a
    return ev['v'] is not None and lo - 1 <= ev['v'] <= hi + 1


def first_diff(tr1, tr2):
    if len(tr1) != len(tr2):
        return f'length {len(tr1)} != {len(tr2)}'
    for t, (a, b) in enumerate(zip(tr1, tr2)):
        if a != b:
            ks = [f'{k}: {a["sc"].get(k)} != {b["sc"].get(k)}' for k in sorted(set(a['sc']) | set(b['sc']), key=str)
                  if a['sc'].get(k) != b['sc'].get(k)][:6]
            if a['ents'] != b['ents']:
                ks.append(f'entities {len(a["ents"])} vs {len(b["ents"])}: '
                          f'{[e for e in a["ents"] if e not in b["ents"]][:2]} / {[e for e in b["ents"] if e not in a["ents"]][:2]}')
            if a['st'] != b['st']:
                ks.append('storage rlk:pinv')
            return f'tick {t}: ' + '; '.join(ks)
    return None


# The other lanes of round Z (the merged tree against the tree before the round): their bookkeeping objectives and scratch
# registers are not part of an item's effect - ZE (the player's health / hunger read on change, the mob bars written on
# change), ZR (zone slices, wave batches), ZM (the shield bar's last width, cm/clean's idle counter), ZC (the mark upkeep).
ROUND_OBJ = ('hpDmg', 'hpDth', 'hpOk', 'hbW', 'hbH', 'hbM', 'foodC', 'zs', 'cmShW', 'swT', 'swPrev')
ROUND_SCRATCH = (('#cmClT', 'tmp'), ('#zbOn', 'room'), ('#mobLeft', 'room'), ('#arMkOff', 'tmp'), ('#zs', 'room'), ('#zn', 'room'))
# round D (12-13b, the death sequence): the motion's and the sequence's objectives, their constants and registers on tmp
ROUND_OBJ += ('dthP', 'dthT', 'dmOn', 'dmT', 'dmKind', 'dmChar')
ROUND_PREFIX = ('#dth', '#dm')


def unround(st, ign=()):
    """A state without what this round added on purpose: the wake counter #itAw, the scratch register of the gourd's
    wake line (#gourdW, items/proc/gourd_tick) and the common entity tag rlk_ie."""
    sc = {k: v for k, v in st['sc'].items() if k not in (('#itAw', 'itv'), ('#gourdW', 'itv')) and k not in ign
          and k[1] not in ROUND_OBJ and k not in ROUND_SCRATCH
          and not (k[1] == 'tmp' and k[0].startswith(ROUND_PREFIX))}
    ents = sorted(((e[0], tuple(t for t in e[1] if t != 'rlk_ie'), e[2], e[3]) for e in st['ents']), key=repr)
    return {'sc': sc, 'ents': ents, 'st': st['st']}


def run_item(iid):
    """Worker: the fight of one item (or a loadout), gated and with the gates forced open. -> result dict"""
    items = LOADOUTS.get(iid, [iid])
    res = {'id': iid}
    t0 = time.time()
    w = world()
    tips = {}
    for i in items:
        w.set_star(i, 3)
        tips[i] = itsim.tooltip(w.s, i)
        w.set_star(i, 0)
    w.tick(2)
    w.rec = True
    plan, obs = {}, {'sidebars': item_sidebars()}
    n0 = w.s.n
    fight(w, items, plan, obs)
    res['ticks'] = len(w.trace)
    res['cmds'] = (w.s.n - n0) / max(1, len(w.trace))
    res['plan'] = plan
    # D1
    sinks = [d for (t, k, d) in obs['log'] if k in ('apply', 'heal', 'shield', 'bol', 'cost', 'dmgadd') and lane_fn(d['fn'])]
    d1 = []
    for i in items:
        for line, parts in tip_numbers(tips[i]):
            d1.append((i, line, any(produced(ev, parts) for ev in sinks)))
    res['d1'] = d1
    res['fns'] = sorted({d['fn'] for d in sinks})
    # D2
    res['d2'] = sorted({(d['fn'], d['sub'], d['skill']) for (t, k, d) in w.s.log
                        if k == 'apply' and d['fn'].startswith('rlk:items/') and (d['sub'] != 1 or d['skill'] != 0)})
    res['d3'] = {k: obs[k] for k in ('left', 'side', 'ents', 'asleep', 'stats')}
    res['d4'] = sorted((str(k), v) for k, v in w.s.errors.items() if lane_fn(k[0]))
    tr1 = w.trace
    # G: the same script, gates forced open
    w2 = world(awake=True)
    for i in items:
        w2.set_star(i, 3)
        itsim.tooltip(w2.s, i)
        w2.set_star(i, 0)
    w2.tick(2)
    w2.rec = True
    n0 = w2.s.n
    fight(w2, items, dict(plan))
    res['cmds_awake'] = (w2.s.n - n0) / max(1, len(w2.trace))
    res['g'] = first_diff(tr1, w2.trace)
    if BASE:                                             # B: the same script on the tree before this round
        w3 = world(dp=BASE)
        for i in items:
            w3.set_star(i, 3)
            itsim.tooltip(w3.s, i)
            w3.set_star(i, 0)
        w3.tick(2)
        w3.rec = True
        n0 = w3.s.n
        fight(w3, items, dict(plan))
        res['cmds_base'] = (w3.s.n - n0) / max(1, len(w3.trace))
        ign = BASE_IGNORE.get(iid, set())
        res['b'] = first_diff([unround(x, ign) for x in tr1], [unround(x, ign) for x in w3.trace])
    res['wall'] = time.time() - t0
    return res


def _run(iid):
    out = {}

    def go():
        try:
            out['r'] = run_item(iid)
        except Exception as e:                       # noqa: BLE001
            import traceback
            out['r'] = {'id': iid, 'crash': traceback.format_exc()[-1500:] or repr(e)}
    th = threading.Thread(target=go)
    th.start()
    th.join()
    return out['r']


# ---------------------------------------------------------------------------------------------- static
def fn_lines(sub=''):
    for p in sorted((FN / sub).rglob('*.mcfunction')):
        rel = p.relative_to(FN).as_posix()[:-11]
        for n, l in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
            l = l.strip()
            if l and not l.startswith('#'):
                yield rel, n, l[1:] if l.startswith('$') else l


def md_entries(path):
    ents, cur = {}, None
    for l in path.read_text(encoding='utf-8').split('\n'):
        m = re.match(r'^\d+\. (.+) `([a-z_0-9]+)`\s*$', l)
        if m:
            cur = m.group(2)
            ents[cur] = []
            continue
        if l.startswith('## '):
            cur = None
        if cur and (l.startswith('    ') or l == ''):
            ents[cur].append(l[4:] if l.startswith('    ') else '')
    for v in ents.values():
        while v and v[0] == '':
            v.pop(0)
        while v and v[-1] == '':
            v.pop()
    return ents


def section_T(w):
    s = w.s
    reg = s.storage['rlk:items']['registry']
    ids = [i for i in s.storage['rlk:items']['ids'] if reg[i].get('rarity') != 'character']
    md = md_entries(DP / 'items.md')
    ck('T1 items.md lists exactly the registered items', sorted(md) == sorted(ids),
       f'{sorted(set(md) ^ set(ids))[:8]}')
    bad = []
    tips = {}
    for i in ids:
        w.set_star(i, 3)
        tip = itsim.tooltip(s, i)
        tips[i] = tip
        t2 = [tip[0].replace(' ★★★', '')] + tip[1:]
        if md.get(i) != t2:
            bad.append(i)
    ck('T2 items.md = the in-game tooltip at ★★★, every item', not bad, f'{len(bad)} differ: {bad[:8]}')
    for h in ('common', 'rare', 'unique', 'legendary', 'mythic'):
        m = re.search(rf'^## {h}.*? — (\d+)개', (DP / 'items.md').read_text(encoding='utf-8'), re.M)
        n = sum(1 for i in ids if {'epic': 'unique'}.get(reg[i]['rarity'], reg[i]['rarity']) == h)
        ck(f'T3 items.md heading count {h}', bool(m) and int(m.group(1)) == n, f'{m and m.group(1)} vs {n}')
    # engravings.md
    ereg = s.storage['rlk:engravings']['registry']
    eids = s.storage['rlk:engravings']['ids']
    emd = md_entries(DP / 'engravings.md')
    ck('T4 engravings.md lists exactly the registered engravings', sorted(emd) == sorted(eids),
       f'{sorted(set(emd) ^ set(eids))}')
    bad = []
    for e in eids:
        game = []
        for t in ereg[e]['tiers']:
            game += [render(x) for x in t['on']]
            off = ''.join(render(x) for x in t['off']).replace(' ', '')
            if off != ''.join(render(x) for x in t['on']).replace(' ', ''):
                bad.append(e + ':on/off')
        mdl = [l.strip() for l in emd.get(e, []) if l.strip() and not l.strip().startswith('참고')]
        if [g.strip() for g in game] != mdl:
            bad.append(e)
    ck('T5 engravings.md = the in-game tier text (on = off wording), every engraving', not bad, f'{bad[:8]}')
    # every item's two engravings exist
    bad = [i for i in ids if len(reg[i].get('engravings', [])) != 2 or any(e not in ereg for e in reg[i]['engravings'])]
    ck('T6 every item carries two registered engravings', not bad, f'{bad[:8]}')
    # the stat lines of the tooltip = what the inventory scan adds to the player, at every enhancement stage
    fac = s.storage['rlk:tune']['fac']
    bad = []
    n = 0
    for i in ids:
        st_def = reg[i].get('stats') or {}
        if not st_def:
            continue
        w.give(i, star=0)
        for star in range(4):
            w.set_star(i, star)
            w.setp('invDirty', 2)
            w.tick(3)
            tip = itsim.tooltip(s, i)
            shown = sorted(int(m) for l in tip[1:(tip.index('') if '' in tip else len(tip))] for m in re.findall(r'\+(\d+)', l))
            got = {k: w.psc('eq' + k[0].upper() + k[1:]) for k in st_def}
            if 'moveSpeed' in got and 'dash' in reg[i].get('engravings', []):      # the one engraving with a 1-piece tier
                got['moveSpeed'] -= w.sc('#es_dash1')
            want = {k: (int(v) * int(fac[star]['a']) + 500) // 1000 for k, v in st_def.items()}
            n += 1
            if got != want or shown != sorted(got.values()):
                bad.append((i, star, shown, got, want))
        w.take(i)
        w.tick(3)
        if any(w.psc('eq' + k[0].upper() + k[1:]) for k in st_def):
            bad.append((i, 'left behind', {k: w.psc('eq' + k[0].upper() + k[1:]) for k in st_def}))
    ck(f'T7 stat lines of the tooltip = the stats the inventory scan gives, stages 0-3 ({n} item stages)', not bad and n > 0,
       f'{len(bad)}: {bad[:4]}')
    for i in ids:
        w.set_star(i, 3)
    return ids, tips, reg


def section_S(w, ids, reg):
    s = w.s
    lines = list(fn_lines())
    text = collections.defaultdict(list)
    for rel, n, l in lines:
        text[rel].append(l)
    tune = s.storage['rlk:tune']['t']
    code = [(rel, l) for rel, n, l in lines if rel.startswith(('items/proc/', 'items/hook/', 'engravings/', 'player/',
                                                               'combat/', 'char/', 'element/', 'items/calc', 'items/slate'))]
    blob = '\n'.join(l for rel, l in code)
    bad = []
    for i in ids:
        tcs = {x['n'] for x in tune.get(i, [])}
        for txt, tks in tk_consts(reg[i]):
            for tk in tks:
                c = tk['c']
                if c not in tcs:
                    bad.append(f'{i}:{c} not in tune table')
                if not re.search(re.escape(c) + r' (tmp|itv)\b', blob):
                    bad.append(f'{i}:{c} never read by code')
        for c in tcs:
            if not re.search(re.escape(c) + r' (tmp|itv)\b', blob):
                bad.append(f'{i}:{c} (tune) never read by code')
    ck('S1 tooltip placeholders are tune-table constants that the code reads', not bad, f'{bad[:8]}')
    # S2: scores read by lane functions are written somewhere
    written = set()
    for rel, n, l in lines:
        for m in re.finditer(r'scoreboard players (?:set|add|remove|reset|operation) (#\w+) (\w+)', l):
            written.add((m.group(1), m.group(2)))
        for m in re.finditer(r'store (?:result|success) score (#\w+) (\w+)', l):
            written.add((m.group(1), m.group(2)))
    for (h, o), v in s.scores.items():                   # constants set by macro / generated tables during load
        if isinstance(h, str):
            written.add((h, o))
    bad = set()
    for rel, n, l in lines:
        if not rel.startswith(('items/', 'engravings/')):
            continue
        reads = re.findall(r'(?:if|unless) score (#\w+) (\w+)', l)
        reads += re.findall(r'(?:if|unless) score \S+ \S+ (?:<|<=|=|>=|>) (#\w+) (\w+)', l)
        reads += re.findall(r'scoreboard players operation \S+ \S+ \S+ (#\w+) (\w+)', l)
        reads += re.findall(r'scoreboard players get (#\w+) (\w+)', l)
        for r in reads:
            if r not in written and '$(' not in l:
                bad.add(f'{rel}: {r[0]} {r[1]}')
    ck('S2 every score an item / engraving function reads is written somewhere', not bad, f'{sorted(bad)[:8]}')
    bad = [f'{rel}:{n}' for rel, n, l in lines if rel.startswith(('items/', 'engravings/', 'lvup/', 'ench/', 'bal/'))
           and re.search(r'scoreboard players (add|remove) \S+ \S+ -\d', l)]
    ck('S3 no negative literal in scoreboard add / remove', not bad, f'{bad[:8]}')
    bad = []
    for rel, ls in text.items():
        if not rel.startswith('items/proc/'):
            continue
        for k, l in enumerate(ls):
            if l == 'tag @e[tag=rlk_hit,limit=1] add rlk_abt' and not any(' add rlk_hit' in x for x in ls[:k]):
                bad.append(rel)
    ck('S4 a shot trail has its target (rlk_hit is tagged before rlk_abt is taken from it)', not bad, f'{bad}')
    # S5 seconds
    full = text['items/hook/tick_full']
    tim = [m.group(1) for l in full for m in [re.fullmatch(r'execute if score (\S+ \S+) matches 1\.\. run scoreboard players remove \1 1', l)]
           if m and m.group(1) != '#itAw itv']
    bad = []
    for i in ids:
        for txt, tks in tk_consts(reg[i]):
            for tk in tks:
                if tk.get('u') != '초':
                    continue
                c = re.escape(tk['c']) + r' tmp'
                ok = (tk.get('x'), tk.get('d')) == (1, 20) and any(
                    re.search(r'operation (\S+ \S+) = ' + c, l) or re.search(r'(%=|\+=|>=|<|>|<=) ' + c, l)
                    or re.search(r'if score \S+ \S+ (>=|<|>|<=|=) ' + c, l) for rel, l in code)
                if not ok:
                    bad.append(f'{i}:{tk["c"]}')
    ck('S5 a tooltip number in seconds is a tick constant (x1/20) used as timer / lifetime / stamp / interval', not bad, f'{bad[:8]}')
    # S6 the sleep gate
    ck('S6a tick_full decrements the gated timers', len(tim) >= 55, f'{len(tim)}')
    gated = set(tim) | {'@s demonoBuff'}
    tre = '|'.join(re.escape(t) for t in gated)
    start = re.compile(r'^(?P<pre>(?:execute .*? run )?)(?:scoreboard players (?:operation (?:' + tre + r') (?:=|\+=|>|\*=) (?P<src>\S+ \S+)'
                       r'|(?:set|add) (?:' + tre + r') (?P<n>\d+))|.*store (?:result|success) score (?:' + tre + r')\b.*)$')
    lit = {'#st2 tmp': 2, '#st3 tmp': 3, '#st30 tmp': 30}
    bad = []
    seen = 0
    for rel, ls in text.items():
        if rel == 'items/hook/tick_full':
            continue
        for k, l in enumerate(ls):
            m = start.match(l)
            if not m or (m.group('n') is not None and int(m.group('n')) == 0):
                continue
            seen += 1
            if rel == 'items/proc/source':
                ok = 'scoreboard players operation #itAw itv > #srcDur tmp' in ls[:k]
            elif m.group('src'):
                ok = k > 0 and ls[k - 1] == f"{m.group('pre')}scoreboard players operation #itAw itv > {m.group('src')}"
            elif m.group('n') is not None:
                w0 = re.fullmatch(re.escape(m.group('pre')) + r'scoreboard players operation #itAw itv > (#st\d+ tmp)', ls[k - 1]) if k else None
                ok = bool(w0) and lit.get(w0.group(1), 0) >= int(m.group('n'))
            else:
                ok = False
            if not ok:
                bad.append(f'{rel}: {l[:90]}')
    ck('S6b every start of a gated timer is preceded by its wake line (whole datapack)', not bad and seen >= 55, f'{seen} starts; {bad[:6]}')
    for c, v in lit.items():
        ck(f'S6c {c} = {v}', s.sc(c.split()[0], 'tmp') == v)
    tp = text['items/hook/tick_player']
    gates = [l for l in tp if l.endswith('run return run function rlk:items/hook/tick_full')]
    ck('S6d tick_player: the awake gate comes first', tp and tp[0] == 'execute if score #itAw itv matches 1.. run return run function rlk:items/hook/tick_full' and len(gates) == 2, f'{tp[:1]}')
    rest = [l for l in tp if l not in gates]

    def norm(l):                                      # the two sidebars the idle path runs only while the item is held
        return re.sub(r'^execute if score @s it_(ember_oath|night_stars) matches 1\.\. run (function rlk:items/proc/(oath|night)_side)$', r'\2', l)
    it = iter(full)
    ck('S6e the idle path is a sub-sequence of the full path', all(any(norm(l) == f for f in it) for l in rest), f'{rest}')
    ck('S6f tick_full counts the gate down first', full[0] == 'execute if score #itAw itv matches 1.. run scoreboard players remove #itAw itv 1')
    for rel, flag in (('items/hook/on_basic_attack', '#craneQ itv 1'), ('items/hook/on_hit', '#lilyHit itv 1'),
                      ('items/proc/lion_queue', '#lionQ itv 1'), ('items/hook/on_bol_clear', '#nurseQ itv 1'),
                      ('items/proc/page_orb_gain', 'add @s forbPages 1')):
        ls = text[rel]
        k = next((k for k, l in enumerate(ls) if l.endswith(flag)), None)
        ck(f'S6g {rel}: the queued flag wakes the item tick', k is not None and k > 0 and ls[k - 1].endswith('scoreboard players operation #itAw itv > #st2 tmp'))
    for rel in ('items/equip_scan', 'items/tune/apply'):
        ck(f'S6h {rel} wakes the item tick', 'scoreboard players operation #itAw itv > #st2 tmp' in text[rel])
    ck('S6i demono_tick keeps the item tick awake while the magic lasts', 'scoreboard players operation #itAw itv > @s demonoBuff' in text['items/proc/demono_tick'])
    ck('S6j load wakes the item tick (items/register)', 'scoreboard players set #itAw itv 2' in text['items/register'])
    wa = text['items/hook/wake_all']
    need = [t.replace('@s ', '@a[tag=player,limit=1] ') for t in sorted(gated)]
    miss = [t for t in need if f'scoreboard players operation #itAw itv > {t}' not in wa]
    ck('S6n load re-arms the gate from every gated timer (items/hook/wake_all, called by items/register)',
       not miss and 'function rlk:items/hook/wake_all' in text['items/register']
       and text['items/register'].index('function rlk:items/hook/wake_all') > text['items/register'].index('scoreboard players set #itAw itv 2'),
       f'{miss[:6]}')
    tw = text['items/hook/tick_world']
    wtags = re.findall(r'@e\[tag=(rlk_\w+)\] at @s run', '\n'.join(tw))
    ck('S6k tick_world: one check of the common tag, then the 21 kinds', tw[0] == 'execute unless entity @e[tag=rlk_ie,limit=1] run return 0' and len(wtags) == 21, f'{len(wtags)}')
    bad = []
    for rel, n, l in lines:
        for t in wtags:
            if re.search(r'"' + t + r'"', l) and 'summon' in l and '"rlk_ie"' not in l:
                bad.append(f'{rel}:{n} {t}')
            if re.search(r' add ' + t + r'$', l) and not rel.endswith('ie_adopt'):
                bad.append(f'{rel}:{n} tag add {t}')
    ck('S6l every entity tick_world ticks is summoned with rlk_ie', not bad, f'{bad[:6]}')
    ck('S6m ie_adopt covers the 21 kinds', all(f'tag @e[tag={t},tag=!rlk_ie] add rlk_ie' in text['items/hook/ie_adopt'] for t in wtags))


def section_E(w0):
    s = w0.s
    emd = (DP / 'engravings.md').read_text(encoding='utf-8')
    ereg = s.storage['rlk:engravings']['registry']
    for e, frag, consts in ENG:
        m = re.search(r'`' + e + r'`.*?(?=\n\d+\. |\Z)', emd, re.S)
        game = ' '.join(render(x).strip() for t in ereg[e]['tiers'] for x in t['on'])
        flat = ' '.join(l.strip() for l in (m.group(0) if m else '').split('\n'))
        ok = frag in flat and frag in game and all(s.sc(c, o) == v for c, o, v in consts)
        ck(f'E1 {e}: "{frag}"', ok, f'md {frag in flat} game {frag in game} ' + ', '.join(f'{c}={s.sc(c, o)} (text {v})' for c, o, v in consts))
    left = [e for e in s.storage['rlk:engravings']['ids'] if e not in {x[0] for x in ENG}]
    ck('E2 every engraving is in the table', not left, f'{left}')

    # item-effect damage vs the engravings that depend on it, through the real combat/apply
    def dealt(eng, n, item_hit):
        w = world()
        w.give('demonomicon')
        m = w.mob()
        w.tick(2)
        s = w.s
        if eng:
            s.setsc(eng, 'engN', n)
        hp0 = w.hp(m)
        if item_hit:
            s.setsc(w.P, 'demonoType', 3)
            s.call('rlk:items/proc/demono_fireball', w.pc())
            marks = [d for d in w.events(0) if d['fn'].startswith('rlk:items/proc/demono')]
            return hp0 - w.hp(m), marks[-1]['sub'] if marks else None
        w.hit(260, 4)
        return hp0 - w.hp(m), None
    base_i, sub = dealt(None, 0, True)
    ck('E3 demonomicon magic is item-effect damage (#sub itv 1)', sub == 1 and base_i > 0, f'sub {sub} dmg {base_i}')
    coop_i, _ = dealt('coop', 2, True)
    ck('E4 coop (2): item-effect damage +25%', abs(coop_i - base_i * 125 // 100) <= 1, f'{base_i} -> {coop_i}')
    base_s, _ = dealt(None, 0, False)
    coop_s, _ = dealt('coop', 2, False)
    ck('E5 coop (2) does not touch skill damage', coop_s == base_s, f'{base_s} -> {coop_s}')
    for eng in ('tide', 'vajra'):
        a, _ = dealt(eng, 4, True)
        b, _ = dealt(eng, 4, False)
        ck(f'E6 {eng} (4): nothing added to item-effect damage, something added to skill damage', a == base_i and b > base_s,
           f'item {base_i} -> {a}, skill {base_s} -> {b}')


def section_cost():
    out = {}
    for name, items in (('none', []), ('small3', ['whetstone', 'hood', 'pebble']), ('late18', LOADOUTS['late18'])):
        row = {}
        for awake in (False, True):
            w = World(DP, awake=awake)
            for i in items:
                w.give(i)
            w.tick(30)
            s = w.s
            i0, n0 = dict(s.incl), s.n
            w.tick(200)
            f = lambda k: (s.incl[k] - i0.get(k, 0)) / 200    # noqa: E731
            row['open' if awake else 'gated'] = (f('rlk:items/hook/tick_player'), f('rlk:items/hook/tick_world'), (s.n - n0) / 200)
        out[name] = row
        g, o = row['gated'], row['open']
        print(f'$ {name:7s} idle, commands / tick: items/hook/tick_player {o[0]:.1f} -> {g[0]:.1f}, '
              f'items/hook/tick_world {o[1]:.1f} -> {g[1]:.1f}, player tick + world hooks {o[2]:.1f} -> {g[2]:.1f} (gates open -> gated)')
    ck('$1 no item: the item tick idles under 20 commands', out['none']['gated'][0] < 20, f'{out["none"]}')
    ck('$2 no item entity: the world hook is one check', out['none']['gated'][1] <= 2, f'{out["none"]}')
    ck('$3 gated <= gates open', all(r['gated'][2] <= r['open'][2] for r in out.values()))


def main():
    t0 = time.time()
    w = world()
    errs = sorted((str(k), v) for k, v in w.s.errors.items() if lane_fn(k[0]))
    ck('L1 rlk:load: no interpreter error in an item / engraving function', not errs, f'{errs[:5]}')
    ids, tips, reg = section_T(w)
    section_S(w, ids, reg)
    print(f'T S done {time.time() - t0:.0f} s')
    section_E(w)
    print(f'E done {time.time() - t0:.0f} s')
    section_cost()
    print(f'$ done {time.time() - t0:.0f} s')
    todo = [i for i in ids + list(LOADOUTS) if not ONLY or i in ONLY]
    with multiprocessing.Pool(JOBS) as pool:
        results = pool.map(_run, todo, chunksize=1)
    d1_all = d1_ok = d1_solo = d1_solo_ok = 0
    untested = []
    for r in results:
        i = r['id']
        if 'crash' in r:
            ck(f'D0 {i}: the fight runs', False, r['crash'])
            continue
        for iid, line, ok in r['d1']:
            d1_all += 1
            d1_solo += i not in LOADOUTS
            d1_solo_ok += bool(ok) and i not in LOADOUTS
            if ok:
                d1_ok += 1
            elif (iid, line.split(':')[0]) in WAIVE:
                untested.append(f'{iid}: {line.strip()}  [{WAIVE[(iid, line.split(":")[0])]}]')
            else:
                ck(f'D1 {iid}: "{line.strip()}" is a value its code produced', i in LOADOUTS, f'functions seen: {[f.split("/")[-1] for f in r["fns"]]}')
        ck(f'D2 {i}: item damage is marked as item effect, not skill', not r['d2'], f'{r["d2"][:4]}')
        d3 = r['d3']
        ck(f'D3 {i}: gone from the inventory -> no sidebar line, no item entity, stats back, tick asleep',
           not d3['left'] and not d3['side'] and not d3['ents'] and d3['asleep'] and not d3['stats'], f'{d3}')
        ck(f'D4 {i}: no interpreter error in an item / engraving function', not r['d4'], f'{r["d4"][:3]}')
        ck(f'G {i}: gated = gates forced open, tick for tick ({r["ticks"]} ticks)', r['g'] is None, f'{r["g"]}')
        if 'b' in r:
            if i in BASE_DIFF:
                print(f'   B {i}: differs from the base tree as intended ({BASE_DIFF[i]}): {str(r["b"])[:160]}')
                ck(f'B {i}: the intended difference from the base tree is there', r['b'] is not None)
            else:
                ck(f'B {i}: this tree = the base tree, tick for tick ({r["ticks"]} ticks; minus #itAw, #gourdW and the tag rlk_ie)',
                   r['b'] is None, f'{r["b"]}')
    solo = [r for r in results if 'crash' not in r and r['id'] not in LOADOUTS]
    if solo:
        a = sum(r['cmds'] for r in solo) / len(solo)
        b = sum(r['cmds_awake'] for r in solo) / len(solo)
        print(f'$ scripted fight, one item (mean of {len(solo)}): {b:.0f} -> {a:.0f} commands / tick (gates open -> gated; HUD functions stubbed)')
    for r in results:
        if r['id'] in LOADOUTS and 'crash' not in r:
            print(f'$ scripted fight, {r["id"]}: {r["cmds_awake"]:.0f} -> {r["cmds"]:.0f} commands / tick')
    if solo and 'cmds_base' in solo[0]:
        c = sum(r['cmds_base'] for r in solo) / len(solo)
        print(f'$ scripted fight against the base tree, one item (mean of {len(solo)}): {c:.0f} -> {a:.0f} commands / tick')
        for r in results:
            if r['id'] in LOADOUTS and 'crash' not in r:
                print(f'$ scripted fight against the base tree, {r["id"]}: {r["cmds_base"]:.0f} -> {r["cmds"]:.0f} commands / tick')
    print(f'D1: {d1_solo_ok}/{d1_solo} tooltip "<stat>의 N%" numbers reproduced by the single-item fights (asserted), '
          f'{d1_ok - d1_solo_ok}/{d1_all - d1_solo} again in the loadout fights (not asserted: no targeted trigger there); waived {len(untested)}')
    for u in untested:
        print('   waived', u)
    print(f'wall {time.time() - t0:.0f} s')
    return summary('test_items')


if __name__ == '__main__':
    threading.stack_size(512 * 1024 * 1024)
    box = []
    th = threading.Thread(target=lambda: box.append(main()))
    th.start()
    th.join()
    sys.exit(box[0] if box else 1)
