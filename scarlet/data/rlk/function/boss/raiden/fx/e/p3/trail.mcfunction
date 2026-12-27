# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 큰 칼이 지나온 자리(tools/mboss_raiden/trail3.py)의 새 조각: 두 틱 뒤에 펴진다. 그 사이에 패턴이 끝나 펴지 못하면 5틱 뒤에 사라진다
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_sw,tag=rlk_rd_new] rdm 5
tag @e[type=minecraft:text_display,tag=rlk_rd_sw,tag=rlk_rd_new] remove rlk_rd_new
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
