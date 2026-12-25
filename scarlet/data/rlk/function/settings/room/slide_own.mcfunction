# 밀려나는 가운데 스킨 (생성된 표가 부른다: storage rlk:skin v 의 x y s, #wdT tmp = 그 틱의 좌우 각도, #wdE tmp = 돌려 두었던 것이 남은 만큼 %)
scoreboard players operation #wdYaw tmp = #wdOy tmp
scoreboard players operation #wdYaw tmp *= #wdE tmp
scoreboard players operation #wdYaw tmp /= #100 tmp
scoreboard players operation #wdT tmp += #wdYaw tmp
execute store result storage rlk:skin v.y float 0.00017453293 run scoreboard players get #wdT tmp
scoreboard players operation #wdPch tmp = #wdOp tmp
scoreboard players operation #wdPch tmp *= #wdE tmp
scoreboard players operation #wdPch tmp /= #100 tmp
scoreboard players operation #wdT tmp = #wdPch tmp
scoreboard players add #wdT tmp 600
execute store result storage rlk:skin v.p float 0.00017453293 run scoreboard players get #wdT tmp
function rlk:settings/room/slide_to with storage rlk:skin v
