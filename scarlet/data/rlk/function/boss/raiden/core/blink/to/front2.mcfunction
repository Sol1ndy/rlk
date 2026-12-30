# 자리 front2: 아바타에서 4.2칸, 지금 있는 쪽을 화면의 ±30도 안으로 당긴 각도. #bkI: 0 이면 적어도 14도 비켜서고, 1 이면 화면의 오른쪽으로 그만큼, 2 이면 카메라의 줄에, 3 이면 화면의 왼쪽으로 그만큼. 1 = 찾았다
execute if score #bkA rdm matches 31.. run scoreboard players set #bkA rdm 30
execute if score #bkA rdm matches ..-31 run scoreboard players set #bkA rdm -30
execute if score #bkI rdm matches 0 run function rlk:boss/raiden/core/blink/aside/14
execute if score #bkI rdm matches 1 if score #bkA rdm matches ..13 run scoreboard players set #bkA rdm 14
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm 0
execute if score #bkI rdm matches 3 if score #bkA rdm matches -13.. run scoreboard players set #bkA rdm -14
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/42 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/36 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/50 run return 1
return fail
