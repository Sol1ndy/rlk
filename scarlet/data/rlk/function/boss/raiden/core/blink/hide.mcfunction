# 몸이 없어진다(@s = 몸): 맞지 않고, 아바타가 비켜 갈 것도 없다. 이 사이에 닿은 번개 창을 퍼펙트 패링하면 균형치는 깎인다
execute if score #ph rdm matches ..2 run function rlk:boss/raiden/rig/hide
execute if score #ph rdm matches 4 run function rlk:boss/raiden/rig2/hide
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/rig3/hide
tag @s add rlk_mb_inv
tag @s add rlk_bal_hid
tag @s remove rlk_bodyr
scoreboard players set #gone rdm 1
execute if score #bkE rdm matches 0 run function rlk:boss/raiden/core/blink/streak
execute if score #bkE rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/rise
execute if score #bkE rdm matches 1 at @s run function rlk:boss/raiden/fx/snd/rise
