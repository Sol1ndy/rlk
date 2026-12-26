# 공터의 싸움 (@s = 표식, at @s; flow/cp/think, #flZs 1): 입구 바깥에서 지켜본다. 적이나 싸우는 플레이어가 다가오면 그만큼 물러나고, 조용해지면 돌아온다
execute if score #cpP fl matches 2 run return 0
scoreboard players set #cpW fl 0
kill @e[type=minecraft:marker,tag=rlk_cp_bc]
execute if score #cpK fl matches 12.. run return run function rlk:flow/cp/set/halt
function rlk:flow/cp/aside_at with storage rlk:flow zc.tp
execute if entity @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm,distance=..3.5,limit=1] facing entity @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm,sort=nearest,limit=1] feet rotated ~ 0 positioned ~ 201 ~ run function rlk:flow/cp/shun
execute if entity @e[tag=rlk_body,distance=..2.6,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ~ 201 ~ run function rlk:flow/cp/shun
execute if entity @e[type=minecraft:marker,tag=rlk_cp_to,distance=..0.8,limit=1] run return run function rlk:flow/cp/set/halt
execute if entity @e[type=minecraft:marker,tag=rlk_cp_to,distance=..5,limit=1] run return run function rlk:flow/cp/set/walk
function rlk:flow/cp/set/run
