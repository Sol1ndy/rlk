# 서 있는 검기를 이어받는다(@s = 몸): 그 자리에 옮길 표식을 세우고 수명을 늘린다. 없으면(시험) 플레이어 앞에 세운다
execute unless entity @e[type=minecraft:item_display,tag=rlk_rd_wv] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @s feet rotated ~ 0 positioned ^ ^ ^2.9 rotated ~180 0 run function rlk:boss/raiden/fx/p3/wave
execute at @e[type=minecraft:item_display,tag=rlk_rd_wv] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute at @e[type=minecraft:item_display,tag=rlk_rd_wv] run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_wv] rdm 72
# 방금 세운 것(시험, 장면을 건너뛴 틱)은 첫 모습에 머물러 있다: 그대로 두면 갈라진 뒤에 다음 모습으로 넘어가며 90틱을 더 산다
execute as @e[type=minecraft:item_display,tag=rlk_rd_wv] run data modify entity @s {} merge from entity @s data.n
