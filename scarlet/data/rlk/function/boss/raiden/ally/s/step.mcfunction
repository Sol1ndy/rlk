# 곁으로 가는 틱(@s = 표식, at 그 자리)
execute if function rlk:boss/raiden/ally/wrong run return run function rlk:boss/raiden/ally/to/over
execute unless function rlk:boss/raiden/ally/home run return run function rlk:boss/raiden/ally/to/stand
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..3.8] run return run function rlk:boss/raiden/ally/to/over
execute at @s unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..1] run function rlk:boss/raiden/ally/near
function rlk:boss/raiden/ally/near
function rlk:boss/raiden/ally/turned
execute at @s if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.05] if score #t rdm matches -12..12 run function rlk:boss/raiden/ally/to/stand
