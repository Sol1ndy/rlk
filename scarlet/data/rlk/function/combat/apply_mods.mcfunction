# combat/apply 의 피해 보정 묶음 (@s = 몹, at @s). 진짜 피해(#trueDmg 1)는 여기를 건너뜀
# scarlet/ 팩: 레벨 보정 · 저항 · 각인 · 아이템 보정은 없다(고정 스탯)
# 균형치(tools/build_balance.py): 그로기면 받는 피해 증가(보스의 incoming · 체력 바닥보다 먼저)
execute if score @s balMax matches 1.. run function rlk:bal/mods
# 주는 피해 #stOut %(diff/apply), 반올림: 1 이상이던 피해는 1 이상으로 남는다. 보스의 체력 바닥보다 먼저
scoreboard players operation #dmg tmp *= #stOut tmp
scoreboard players add #dmg tmp 50
scoreboard players operation #dmg tmp /= #100 tmp
# 중간보스별 받는 피해 보정(그로기 등)
execute if entity @s[tag=rlk_mb_body] run function rlk:mboss/d/incoming
