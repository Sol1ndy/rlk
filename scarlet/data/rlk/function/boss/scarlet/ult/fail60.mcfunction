# The 60 % fail hit (ULT60_LETHAL false; position = the impact point, the dive on the player): 900 per mille
# of the player's max HP through mboss/pl_dot (no dodge, no parry, no position check: the failed judge is the hit;
# #mbDotLethal 0: it never kills), the impact effects and sound. The push (pl_dot has no knockback) is ult/fail60_push, at her
# landing point (round X).
scoreboard players set #mbDotPct mb 900
# 받는 피해의 난이도(diff/apply: 보통 = 100 %)
execute if score #lvIn opt matches 1.. run scoreboard players operation #mbDotPct mb *= #lvIn opt
execute if score #lvIn opt matches 1.. run scoreboard players operation #mbDotPct mb /= #c100 mb
scoreboard players set #mbDotEl mb 0
scoreboard players set #mbDotLethal mb 0
function rlk:mboss/pl_dot
execute positioned ~ ~0.62 ~ run function rlk:boss/scarlet/fx/p/lunge_hit
execute positioned ~ ~0.62 ~ positioned ~ 201 ~ run function rlk:field/reeds/cut_2
execute positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute positioned ~ ~ ~ run function rlk:boss/scarlet/fx/snd/fail_impact
