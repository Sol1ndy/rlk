# 무릎 꿇는 장면의 한 틱(@s = 몸, #yt = 클립의 틱)
scoreboard players add #yt rdm 1
execute if score #yt rdm matches 4 run function rlk:boss/raiden/core/yield/fly
execute if score #yt rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.6 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #yt rdm matches 17 at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #yt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:8}
execute if score #yt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0.81 ^0.18 run function rlk:boss/raiden/fx/snd/thud
# 스토리에서는 그녀가 빈 하늘을 보는 동안 화면이 어두워진다
execute if score #yt rdm matches 70 if score #flBs fl matches 1 run function rlk:flow/door/fade
execute if score #yt rdm matches 90 run schedule function rlk:boss/raiden/core/over 1t replace
