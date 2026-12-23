"""The 5-segment gauge inside a gauntlet, the judge and the two fail hits of 홍련 (hr_design §1.2, §2.4; lane H1; the
gauntlets call it through api.shield()): shield/arm, shield/tick (the core's per-tick segment check), shield/take,
shield/judge, ult/fail60, ult/fatal, shield/off, and the under bar (hud/bar_shield: #buSub = #gau / 10, #buSubMax 5,
colour api.BU_SHIELD).

The gauge is api.GAUGE_FP (#gau hr, 0-50 = tenths of a segment). Outside the gauntlets the core charges it (core/gauge/*:
+3 per pattern, +5 per landed hit) and U spends it; inside:
- shield/arm (any executor): #gau = 50 in one step (lead60's tick 0, the lead-ins' refill beat #sq_sig refill), #gres 0.
  Silent: the refill effect and sound are the sequence's.
- shield/tick: run by the core every tick of a gauntlet, right after p/<g>/tick. api.PIP_RULE 'perfect_parry': a cut is a
  normal parryable hazard; when its hit on the player was judged a perfect parry the framework leaves #mbDodgeOk mb 1
  (mboss/hurt_dodge) with #parT tmp 3 - the hazard strikes after the module tick, so the module sees it one tick later
  (two for the second tick of the cut's 2-t active window). Then one segment goes (shield/take: -10, never below 0, the
  kit's pip_break at the player + its sound) and #mbDodgeOk is cleared. A perfect dodge (#mbDodgeOk 1, #parT 0), a tier
  2 / 1 parry (a landed hit: no #mbDodgeOk) and walking out take nothing. One cut = one hazard = at most one hit.
- shield/judge (@s any): #gres hr = 1 (the gauge is 0: the deflect; the core starts seq/repel in this tick and the repel's
  first frames are the gold deflect) or 2 (fail: the gauntlet's own branch follows); the gauge is 0 after either outcome.
- ult/fail60 (position = the impact point): mboss/pl_dot api.FAIL60_PM per mille of the player's max HP, physical,
  #mbDotLethal 0 (never kills), the impact effects (kit dive_impact {r:30} + light_column) and the fail_impact sound;
  ult/fail60_push (position = HER landing point; round X): the push ring mboss_lib.push_ring(*api.FAIL60_PUSH) there in the
  same tick (the gauntlet's fail calls both: the player goes straight away from where she lands).
- ult/fatal (@s = the player; F:boss/raiden/hazard/fatal's model): nothing while the player is reviving (rnDie >= 1);
  else player/hurt_do with all current HP (physical), curHealth 0, player/die: it bypasses mboss/hurt, so i-frames, parries
  and every shield are ignored; Ronova's one revive still applies; a death in a test ends in mboss/test/defeat.
- the player's invulnerable skill (#inv sk 1; tools/dev/plan/split/skills.md 10.5) voids both fails: ult/fail60 takes nothing
  (mboss/pl_dot2 asks), its push ring and the knockdown stay out (mboss/pull/start asks; #mbDotDmg 0), ult/fatal does nothing:
  the gauntlet's fail then goes on as with any player who survived it (G1: P2; G2: revive -> lead_re -> G2 again).
- shield/off (any executor): #gau 0 (a cancelled gauntlet, death, cleanup).
"""
from . import api
from . import s3lib as S
from . import blade as B
from .s3lib import sset, fn, part

L, K = api.L, api.K
OBJ = api.OBJ
GAU = api.GAUGE_FP
G = api.GAUGE


FAIL_COL_W, FAIL_COL_T, FAIL_COL_TAG = 0.5, 5, 'rlk_hr_sw_col'
FAIL_COL_RGB = 0xE2B4FF                 # lilac (round V's slash colour)


def build(W):
    w = W.w
    w('shield/arm', [f'# The gauge full ({G["max"]} = 5 segments) in one step (lead60 tick 0, a lead-in\'s refill beat); the last judge',
                     '# result gone.', sset(GAU, G['max']), sset('#shb', 1), sset('#gres', 0)])
    w('shield/off', ['# The gauge empty (a cancelled gauntlet, death, cleanup).', sset(GAU, 0), sset('#shb', 0)])
    w('shield/tick', [
        '# Every gauntlet tick after p/<g>/tick (the core): a cut\'s hit judged a perfect parry (#mbDodgeOk mb 1 from',
        '# mboss/hurt_dodge with #parT tmp 3) takes one segment; a perfect dodge (#parT 0) takes none. The event is cleared.',
        'execute unless score #mbDodgeOk mb matches 1 run return 0',
        'scoreboard players set #mbDodgeOk mb 0',
        'execute unless score #parT tmp matches 3 run return 0',
        f'execute if score #pipoff {OBJ} matches 1 run return 0',
        fn('shield/take')])
    w('shield/take', [f'# One segment goes (-{G["seg"]}, never below 0): the shards and the crack at the player.',
                      f'execute if score {GAU} {OBJ} matches ..0 run return 0',
                      f'scoreboard players remove {GAU} {OBJ} {G["seg"]}',
                      f'execute if score {GAU} {OBJ} matches ..-1 run {sset(GAU, 0)}']
      + S.fx('pip_break', [part(S.DUST['lilac'], 0.4, 0.5, 0.4, 0.1, 14), part('minecraft:end_rod', 0.3, 0.4, 0.3, 0.06, 6)],
             pos=f'at {S.PLAYER} positioned ~ ~1.1 ~')
      + S.snd('pip_break', pos=f'at {S.PLAYER}'))
    w('shield/break', [
        '# 플레이어의 실드 브레이커(@s = 몸; core/fight · bal_tick): 필살기가 차는 게이지에서 #sks 칸을 깎는다. 0 아래로는 내려가지 않는다. 싸움(1 · 2페이즈)',
        '# 에서만: 연참의 다섯 칸은 퍼펙트 패링으로만 깎인다(그때 홍련은 무적이라 스킬이 들어가지도 않는다).',
        f'scoreboard players operation #t5 {OBJ} = #sks {OBJ}', sset('#sks', 0),
        f'execute unless score #ph {OBJ} matches {api.PH["p1"]} unless score #ph {OBJ} matches {api.PH["p2"]} run return 0',
        f'execute if score {GAU} {OBJ} matches ..0 run return 0',
        f'scoreboard players operation #t5 {OBJ} *= #c{G["seg"]} {OBJ}',
        f'scoreboard players operation {GAU} {OBJ} -= #t5 {OBJ}',
        f'execute if score {GAU} {OBJ} matches ..-1 run {sset(GAU, 0)}']
      + S.fx('pip_break', [part(S.DUST['lilac'], 0.4, 0.5, 0.4, 0.1, 14), part('minecraft:end_rod', 0.3, 0.4, 0.3, 0.06, 6)],
             pos='at @s positioned ~ ~1.1 ~')
      + S.snd('pip_break', pos='at @s'))
    w('shield/judge', [
        '# The judge (the final dive\'s contact; the gauntlet at api.JUDGE_T): #gres hr 1 = the gauge is 0 (the deflect: the',
        '# core starts seq/repel in this tick), 2 = fail (the gauntlet\'s own branch follows). The gauge is 0 afterwards.',
        sset('#gres', 1),
        f'execute if score {GAU} {OBJ} matches 1.. run {sset("#gres", 2)}',
        sset(GAU, 0), 'scoreboard players set #mbDodgeOk mb 0'])
    w('ult/fail60', [
        f'# The 60 % fail hit (ULT60_LETHAL false; position = the impact point, the dive on the player): {api.FAIL60_PM} per mille',
        '# of the player\'s max HP through mboss/pl_dot (no dodge, no parry, no position check: the failed judge is the hit;',
        '# #mbDotLethal 0: it never kills), the impact effects and sound. The push (pl_dot has no knockback) is ult/fail60_push, at her',
        '# landing point (round X).']
      + L.pl_dot(api.FAIL60_PM, api.HIT_EL, 0)
      + S.fx('dive_impact', [part(S.DUST['lilac'], 1.2, 0.1, 1.2, 0, 30)], pos='positioned ~ ~0.1 ~', r=30)
      # round V (v_brief §3 VB 4; review v G2: the kit's 9 b light column - two crossed quads over a block wide on the player's own
      # spot - filled over half the screen for 7 frames when the push carried the lens through it): a thin column instead (12-22f: the
      # kit's column of light turned to the camera about the upright, its light a quarter of the card's width: FAIL_COL_W wide,
      # 6 b tall; p/<g>/fail's caller removes it FAIL_COL_T t later)
      + ['execute positioned ~ ~0.1 ~ run ' + B.card('a8', 'col_face', (0, 0, 0), (0, 0, 0, 1), (FAIL_COL_W * 4, 6.0, 1.0),
                                                     FAIL_COL_RGB, (FAIL_COL_TAG,), bb='vertical', tpd=0),
         f'tag {B.SEL.format(B.TAG_NEW)} remove {B.TAG_NEW}']
      + S.snd('fail_impact', pos='positioned ~ ~ ~'))
    w('ult/fail60_push', [
        f'# Round X (x_brief ruling 1, cause 6; position = her landing point, the same tick as ult/fail60): a player within',
        f'# {api.L.num(api.FAIL60_PUSH[0])} b goes straight away from it to {api.L.num(api.FAIL60_PUSH[2])} b in {api.FAIL60_PUSH[1]} t (the framework\'s push ring:',
        '# collision-checked, never into a live hazard). It was centred on the player: a player at the centre goes toward the arena',
        '# start, through her when they faced it.',
        L.push_ring(*api.FAIL60_PUSH),
        '# 강한 타격이므로 플레이어가 넘어진다. player/hit_in 을 거치지 않는 피해(mboss/pl_dot)라 따로 부른다. 맞은 곳의 출처를 홍련이 내려앉은 이 자리에',
        '# 두고 플레이어 쪽을 보게 한다: 넘어지는 쪽과 밀리는 쪽이 같아야 두 움직임이 싸우지 않는다. 피해가 들어가지 않았으면(#mbDotDmg 0) 넘어지지 않는다.',
        'kill @e[type=minecraft:marker,tag=rlk_plkb_source]',
        'summon minecraft:marker ~ ~ ~ {Tags:["rlk_plkb_source"]}',
        'execute as @e[type=minecraft:marker,tag=rlk_plkb_source,limit=1] at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0',
        f'execute if score #mbDotDmg mb matches 1.. as {S.PL[:-1]},scores={{dead=0}}] at @s run function rlk:player/kd/force',
        'kill @e[type=minecraft:marker,tag=rlk_plkb_source]'])
    w('ult/fatal', [
        '# The 5 % instant death (ULT5_LETHAL true; @s = the player): all current HP as the hit (the number, physical), curHealth',
        '# 0, player/die. It bypasses mboss/hurt (i-frames and parries are ignored); the death ends in player/hook_respawn.',
        '# 플레이어의 무적 스킬(#inv sk 1) 동안에는 아무 일도 없다: 살아남은 것이므로 core/g/end 가 연참을 다시 건다(core/revive).',
        'execute if score #inv sk matches 1 run return 0',
        'scoreboard players operation #hurtDmg tmp = @s curHealth',
        f'scoreboard players set #elem tmp {api.HIT_EL}',
        'function rlk:player/hurt_do',
        'scoreboard players set @s curHealth 0',
        'function rlk:player/die'])
    w('hud/bar_shield', [f'# The under bar = the 5-segment gauge (bars hook): #gau / {G["seg"]} of {api.PIPS}, electro.',
                         f'scoreboard players operation #buSub bu = {GAU} {OBJ}',
                         f'scoreboard players operation #buSub bu /= #c10 {OBJ}',
                         f'scoreboard players set #buSubMax bu {api.PIPS}', f'scoreboard players set #buSubCol bu {api.BU_SHIELD}',
                         # round V (v_brief §3 VB 5): the under bar cut into its 5 segments (bossui: dividers)
                         f'scoreboard players set #buSubSeg bu {api.PIPS}'])
