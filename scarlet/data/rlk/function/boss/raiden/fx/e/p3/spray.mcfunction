# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 던진 칼(그 자리와 방향). 낮은 쪽을 칼끝이 지나는 틱과 자루 끝이 지나는 틱에 물이 튄다. 아이템의 개수 = 나이
execute store result score #rdfO tmp run data get entity @s item.count
execute if score #rdfO tmp matches 2 positioned ^1.7 ^ ^1.9 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/spray_0
execute if score #rdfO tmp matches 4 positioned ^1.5 ^ ^1.6 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/spray_1
execute if score #rdfO tmp matches 6 positioned ^1.7 ^ ^1.9 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/spray_0
execute if score #rdfO tmp matches 8 positioned ^1.5 ^ ^1.6 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/spray_1
execute if score #rdfO tmp matches 10 positioned ^1.7 ^ ^1.9 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/spray_0
