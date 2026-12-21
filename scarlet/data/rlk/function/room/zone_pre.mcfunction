# @s = 아직 안 지은 구역 표식 (room/door_pre): 미리 짓기 시작. 보스 구역(room/cboss · room/raiden 이 짓는 것)은 예전처럼 문이 열릴 때 한 번에 짓는다
execute if data entity @s data.boss_id run return 0
execute if data entity @s data.cboss run return 0
execute if entity @s[tag=rlk_zbd] run return 0
function rlk:room/zone_clean
tag @s add rlk_zpb
scoreboard players set #zbOn room 1
