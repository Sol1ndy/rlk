# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 칼에 떨어지는 번개(오프닝의 그림): 하늘에서 칼끝까지. 칼끝에서 부른다. 방향은 쓰지 않는다. 8틱. 지금은 부르는 곳이 없다
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/p3/charge_0
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/p3/charge_1
execute if score #rdfV tmp matches 2 run function rlk:boss/raiden/fx/e/p3/charge_2
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
