# 여기에 설 수 있는가(보는 쪽 = f) -> 1, 아니면 실패. 표식 TO 가 여기에 선다
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_ah","rlk_room","rlk_mb_aux"]}
tp @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] ~ ~ ~ ~ ~
execute if entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..24.6] if function rlk:flow/cp/free unless function rlk:boss/raiden/ally/lens run return 1
return fail
