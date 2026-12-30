# 그녀를 새로 세운다(여기, 보는 쪽으로)
function rlk:boss/raiden/ally/off
summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_al","rlk_hr_part","rlk_room"]}
tp @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] ~ ~ ~ ~ 0
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/rig
