# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# e/born 에서 시계를 돌리는 줄을 뺀 것: e/p3/clock 안에서 부른 조각에 쓴다(그때 e/world 는 이미 돌고 있다)
execute rotated ~ 0 run tp @e[tag=rlk_rd_fx,tag=rlk_rd_new,tag=!rlk_rd_f_jet] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_f_drop,tag=rlk_rd_new] rdm 10
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_f_hot,tag=rlk_rd_new] rdm 8
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_f_jet,tag=rlk_rd_new] rdm 10
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_f_flat,tag=rlk_rd_new] rdm 16
tag @e[tag=rlk_rd_fx,tag=rlk_rd_new] remove rlk_rd_new
