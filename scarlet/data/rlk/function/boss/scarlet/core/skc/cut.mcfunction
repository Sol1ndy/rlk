# 스킬이 도는 패턴을 끊는다(@s = 몸). 패턴의 취소가 판정 · 표식 · 칼빛 · 유령 모습을 치우고, 꼬리표가 없는 예고 카드와 화면 덮개, 앞 패턴이 끝나며
# 두고 간 판정은 여기서 이 틱에 치운다: 남으면 오지 않을 공격을 보고 피하게 된다. 배경의 꽃잎은 남긴다.
# 필살기(공간 참, 거기로 이어질 회전 월륜)는 끊겨도 쓴 것으로 친다: 게이지가 남으면 다음 결정에서 바로 다시 시작한다(ai/decide).
execute if score #pat hr matches 12 run scoreboard players set #gau hr 0
execute if score #pat hr matches 11 if score #ultq hr matches 1 run scoreboard players set #gau hr 0
scoreboard players set #mx_rep hr 0
# 공중이면 한 틱에 바닥으로 옮기지 않고 4틱에 걸쳐 내려온다(core/ground_to 가 #skf 를 본다). 서 있었으면 내려올 것이 없다.
scoreboard players set #skf hr 4
function rlk:boss/scarlet/core/cancel_pat0
execute unless entity @s[tag=rlk_mb_mv] run scoreboard players set #skf hr 0
kill @e[tag=rlk_hr_p]
tag @e[type=minecraft:item_display,tag=rlk_hr_fx_a,tag=!rlk_hr_fx_keep] add rlk_hr_skp
tag @e[type=minecraft:item_display,tag=rlk_hr_skp] add rlk_hr_fx_keep
function rlk:boss/scarlet/fx/clear
tag @e[type=minecraft:item_display,tag=rlk_hr_skp] remove rlk_hr_fx_keep
tag @e[type=minecraft:item_display,tag=rlk_hr_skp] remove rlk_hr_skp
function rlk:boss/scarlet/fx/hud/e/ov_off
execute at @s run function rlk:player/sk/fx/cancel
