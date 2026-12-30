# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 손이 자루를 쥔다(다섯 번, 점점 낮게, 번개와 함께). 지금은 부르는 곳이 없다
execute store result score #rdfH tmp run time query gametime
scoreboard players operation #rdfJ tmp = #rdfH tmp
scoreboard players operation #rdfJ tmp -= #rdfGt tmp
execute unless score #rdfJ tmp matches 0..40 run scoreboard players set #rdfGn tmp 0
scoreboard players operation #rdfGt tmp = #rdfH tmp
scoreboard players add #rdfGn tmp 1
execute if score #rdfGn tmp matches 6.. run scoreboard players set #rdfGn tmp 1
execute if score #rdfGn tmp matches 1 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_1
execute if score #rdfGn tmp matches 2 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_2
execute if score #rdfGn tmp matches 3 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_3
execute if score #rdfGn tmp matches 4 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_4
execute if score #rdfGn tmp matches 5 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_5
