# NB leap (@s = the body, tick 2): the floor point 3.7 .. 4.2 b short of the player (<= 6 b toward them, or back from
# them; probe), then a rise of 2.2 b to above it in 6 t.
function rlk:mboss/mv/dist
scoreboard players operation #t hr = #mbDist mb
scoreboard players remove #t hr 38
execute if score #mbDist mb matches ..41 run scoreboard players set #t hr 42
execute if score #mbDist mb matches ..41 run scoreboard players operation #t hr -= #mbDist mb
scoreboard players operation #t hr /= #c5 hr
execute if score #t hr matches 13.. run scoreboard players set #t hr 12
execute if score #mbDist mb matches 42.. at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run function rlk:boss/scarlet/core/dash/probe
execute if score #mbDist mb matches ..41 at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 run function rlk:boss/scarlet/core/dash/probe
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] positioned ~ 203.2 ~ run function rlk:mboss/mv/glide {t:6}
kill @e[type=minecraft:marker,tag=rlk_hr_dp]
