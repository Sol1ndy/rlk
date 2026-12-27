# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 검기가 플레이어 앞에서 둘로 갈라져 양옆으로 지나간다. 검기가 있던 자리(바닥)에서, 검기가 가던 쪽을 보고 부른다. 날아오던 검기(rlk_rd_wv)는 여기서 거둔다. 양옆의 길을 따라 물이 선다. 20틱
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_wv] rdm 2
tag @e[type=minecraft:item_display,tag=rlk_rd_wv] remove rlk_rd_wv
execute positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/halves
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
