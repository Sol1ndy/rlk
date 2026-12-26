# 가죽이 한 줄 더 찢어진다(@s = 몸, #t = 찢어진 줄). 막아서 찢은 것이면 그 틱의 북이 있는 자리에 표식이 서 있다(p/<키>/r): 치고 난 북은 쉴 때보다 앞으로 나와 있다
scoreboard players operation #dst rdm = #t rdm
execute if score #dst rdm matches 1 run function rlk:boss/raiden/rig2/model/drum/s1
execute if score #dst rdm matches 2 run function rlk:boss/raiden/rig2/model/drum/s2
execute if score #dst rdm matches 3 run function rlk:boss/raiden/rig2/model/drum/s3
execute if score #dst rdm matches 4 run function rlk:boss/raiden/rig2/model/drum/s4
execute if entity @e[type=minecraft:marker,tag=rlk_rd_dr,limit=1] at @e[type=minecraft:marker,tag=rlk_rd_dr,limit=1] rotated as @s rotated ~ 0 positioned ^ ^ ^-1 run return run function rlk:boss/raiden/drum/strip
execute at 524c4b4d-5242-4100-8000-000000000013 rotated as @s rotated ~ 0 positioned ^0 ^4.291 ^-0.896 run function rlk:boss/raiden/drum/strip
