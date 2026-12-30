# (@s = 표식)
execute at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run tp @s ~ ~ ~ ~ ~
function rlk:boss/raiden/ally/sync
function rlk:boss/raiden/ally/show
execute at @s run function rlk:boss/raiden/ally/petals
execute at @s positioned ~ ~1.1 ~ run function rlk:boss/raiden/fx/snd/p3/ally_in
