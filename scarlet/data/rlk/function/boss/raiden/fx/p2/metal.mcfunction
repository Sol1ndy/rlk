# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 갑주에 칼이 부딪친 불티 셋. 부딪친 자리에서 부른다. 세 모양이 번갈아 나온다
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/p2/metal_0
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/p2/metal_1
execute if score #rdfV tmp matches 2 run function rlk:boss/raiden/fx/e/p2/metal_2
function rlk:boss/raiden/fx/e/born
