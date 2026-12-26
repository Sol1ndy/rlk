# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 창이 지나온 자리의 새 조각(아직 글자가 없다): 나오기를 기다리는 점수
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_tr,tag=rlk_rd_new] rdm 60
tag @e[type=minecraft:text_display,tag=rlk_rd_tr,tag=rlk_rd_new] remove rlk_rd_new
schedule function rlk:boss/raiden/fx/e/world 1t replace
