# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 다섯 줄이 한꺼번에 터진다: 남아 있는 줄마다 번개가 솟고(가운데가 가장 높다) 물이 따라 솟았다 떨어진다. 줄은 여기서 거둔다. 줄이 만나는 자리(별이 터지는 자리의 바닥)에서 부른다. 방향은 쓰지 않는다. 번개 5틱
execute as @e[type=minecraft:item_display,tag=rlk_rd_st] at @s run function rlk:boss/raiden/fx/e/p3/star_line
kill @e[type=minecraft:item_display,tag=rlk_rd_st]
execute positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/star
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
