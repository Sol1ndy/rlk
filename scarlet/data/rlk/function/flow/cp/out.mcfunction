# 카메라의 바로 뒤에서 옆으로 나온다 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/lane). 이쪽이 막혔으면 다음에는 반대쪽을 보고, 그동안은 카메라 뒤에서 같은 걸음으로 따라간다
# (4.6칸보다 가까우면 느린 걸음). 플레이어가 서 있으면 거기 선다
execute if score #cpO fl matches 1 if score #cpS fl matches 1 positioned ^2.4 ^ ^-2.5 if function rlk:flow/cp/free positioned as @e[type=minecraft:marker,tag=rlk_cp,limit=1] positioned ^2.6 ^ ^ run return run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute if score #cpO fl matches 1 if score #cpS fl matches 2 positioned ^-2.4 ^ ^-2.5 if function rlk:flow/cp/free positioned as @e[type=minecraft:marker,tag=rlk_cp,limit=1] positioned ^-2.6 ^ ^ run return run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute store success score #cpS fl if score #cpS fl matches 1
scoreboard players add #cpS fl 1
scoreboard players set #cpE fl 0
scoreboard players set #cpF fl 0
execute positioned ^ ^ ^-54.6 unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 1
