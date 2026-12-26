# 새로 세운다 (실행자 없음; flow/cp/tick): 플레이어의 곁에
function rlk:flow/cp/off
execute at @e[tag=rlk_body,limit=1] run summon minecraft:marker ~ 201 ~ {Tags:["rlk_room","rlk_pet","rlk_st_hr"]}
execute as @e[type=minecraft:marker,tag=rlk_st_hr,limit=1] at @s run function rlk:flow/cp/rig
execute as @e[type=minecraft:marker,tag=rlk_st_hr,limit=1] at @s run function rlk:flow/cp/own
execute as @e[type=minecraft:marker,tag=rlk_cp,limit=1] at @s run function rlk:flow/cp/put
