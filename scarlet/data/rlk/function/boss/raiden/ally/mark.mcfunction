# 선 자리를 TO 에 적는다(@s = 표식, at 그 자리)
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_ah","rlk_room","rlk_mb_aux"]}
tp @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] ~ ~ ~ ~ ~
