# 자리 far: 아바타에서 10.5칸, 지금 있는 쪽을 화면의 ±22도 안으로 당긴 각도. #bkI: 0 이면 적어도 17도 비켜서고, 1 이면 화면의 오른쪽으로 그만큼, 2 이면 카메라의 줄에, 3 이면 화면의 왼쪽으로 그만큼. 1 = 찾았다
execute if score #bkA rdm matches 23.. run scoreboard players set #bkA rdm 22
execute if score #bkA rdm matches ..-23 run scoreboard players set #bkA rdm -22
execute if score #bkI rdm matches 0 run function rlk:boss/raiden/core/blink/aside/17
execute if score #bkI rdm matches 1 if score #bkA rdm matches ..16 run scoreboard players set #bkA rdm 17
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm 0
execute if score #bkI rdm matches 3 if score #bkA rdm matches -16.. run scoreboard players set #bkA rdm -17
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/105 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/70 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/45 run return 1
return fail
