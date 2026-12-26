# tools/build_raiden_ghost2.mjs 가 쓴다. 손으로 고치지 않는다
# 북이 찢어져 가라앉은 갑주의 허물: 이 틱에 세운 조각을 북 하나에 .1칸씩 내린다. 큰 손은 땅에 그대로다
execute if score #y rdRigY matches 3..8 run tp @e[type=minecraft:item_display,tag=rlk_rd_ghn,tag=!rlk_rd_ghl] ~ ~-0.1 ~ ~ 0
execute if score #y rdRigY matches 9..14 run tp @e[type=minecraft:item_display,tag=rlk_rd_ghn,tag=!rlk_rd_ghl] ~ ~-0.2 ~ ~ 0
execute if score #y rdRigY matches 15..20 run tp @e[type=minecraft:item_display,tag=rlk_rd_ghn,tag=!rlk_rd_ghl] ~ ~-0.3 ~ ~ 0
execute if score #y rdRigY matches 21.. run tp @e[type=minecraft:item_display,tag=rlk_rd_ghn,tag=!rlk_rd_ghl] ~ ~-0.4 ~ ~ 0
