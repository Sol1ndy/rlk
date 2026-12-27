# p3_ready 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 24 at @e[type=minecraft:marker,tag=rlk_rd_sk] run function rlk:boss/raiden/fx/out/sink
execute if score #ot rdm matches 24 run kill @e[type=minecraft:marker,tag=rlk_rd_sk]
execute if score #ot rdm matches 39 run function rlk:boss/raiden/rig3/volt/v_b/off
