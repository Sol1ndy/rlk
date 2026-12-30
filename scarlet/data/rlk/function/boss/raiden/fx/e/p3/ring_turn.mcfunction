# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
scoreboard players set #rdfQ tmp 0
scoreboard players add #rdfP tmp 1
execute unless score #rdfP tmp matches 0..23 run scoreboard players set #rdfP tmp 0
execute if score #rdfP tmp matches 0 run function rlk:boss/raiden/fx/e/p3/ring_t0
execute if score #rdfP tmp matches 1 run function rlk:boss/raiden/fx/e/p3/ring_t1
execute if score #rdfP tmp matches 2 run function rlk:boss/raiden/fx/e/p3/ring_t2
execute if score #rdfP tmp matches 3 run function rlk:boss/raiden/fx/e/p3/ring_t3
execute if score #rdfP tmp matches 4 run function rlk:boss/raiden/fx/e/p3/ring_t4
execute if score #rdfP tmp matches 5 run function rlk:boss/raiden/fx/e/p3/ring_t5
execute if score #rdfP tmp matches 6 run function rlk:boss/raiden/fx/e/p3/ring_t6
execute if score #rdfP tmp matches 7 run function rlk:boss/raiden/fx/e/p3/ring_t7
execute if score #rdfP tmp matches 8 run function rlk:boss/raiden/fx/e/p3/ring_t8
execute if score #rdfP tmp matches 9 run function rlk:boss/raiden/fx/e/p3/ring_t9
execute if score #rdfP tmp matches 10 run function rlk:boss/raiden/fx/e/p3/ring_t10
execute if score #rdfP tmp matches 11 run function rlk:boss/raiden/fx/e/p3/ring_t11
execute if score #rdfP tmp matches 12 run function rlk:boss/raiden/fx/e/p3/ring_t12
execute if score #rdfP tmp matches 13 run function rlk:boss/raiden/fx/e/p3/ring_t13
execute if score #rdfP tmp matches 14 run function rlk:boss/raiden/fx/e/p3/ring_t14
execute if score #rdfP tmp matches 15 run function rlk:boss/raiden/fx/e/p3/ring_t15
execute if score #rdfP tmp matches 16 run function rlk:boss/raiden/fx/e/p3/ring_t16
execute if score #rdfP tmp matches 17 run function rlk:boss/raiden/fx/e/p3/ring_t17
execute if score #rdfP tmp matches 18 run function rlk:boss/raiden/fx/e/p3/ring_t18
execute if score #rdfP tmp matches 19 run function rlk:boss/raiden/fx/e/p3/ring_t19
execute if score #rdfP tmp matches 20 run function rlk:boss/raiden/fx/e/p3/ring_t20
execute if score #rdfP tmp matches 21 run function rlk:boss/raiden/fx/e/p3/ring_t21
execute if score #rdfP tmp matches 22 run function rlk:boss/raiden/fx/e/p3/ring_t22
execute if score #rdfP tmp matches 23 run function rlk:boss/raiden/fx/e/p3/ring_t23
