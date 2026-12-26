# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 방금 부른 조각(@s 없음, 부른 자리와 방향): 몸이 보는 쪽으로 돌리고(카메라 쪽으로 서는 그림은 두고) 수명을 적고 시계를 돌린다
execute rotated ~ 0 run tp @e[tag=rlk_rd_fx,tag=rlk_rd_new,tag=!rlk_rd_f_jet] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_f_drop,tag=rlk_rd_new] rdm 10
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_f_hot,tag=rlk_rd_new] rdm 8
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_f_jet,tag=rlk_rd_new] rdm 10
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_f_flat,tag=rlk_rd_new] rdm 16
tag @e[tag=rlk_rd_fx,tag=rlk_rd_new] remove rlk_rd_new
schedule function rlk:boss/raiden/fx/e/world 1t replace
