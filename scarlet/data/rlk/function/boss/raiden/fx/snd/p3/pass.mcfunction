# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 칼이 손을 옮긴다(쇠, 작게)
scoreboard players add #rdfW tmp 1
execute unless score #rdfW tmp matches 0..2 run scoreboard players set #rdfW tmp 0
execute if score #rdfW tmp matches 0 at @a[tag=player,limit=1] run playsound minecraft:block.chain.hit hostile @a[tag=player] ~ ~ ~ 0.9 1.7 0.3
execute if score #rdfW tmp matches 0 at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.3 1.9 0.1
execute if score #rdfW tmp matches 1 at @a[tag=player,limit=1] run playsound minecraft:block.chain.hit hostile @a[tag=player] ~ ~ ~ 0.9 1.598 0.3
execute if score #rdfW tmp matches 1 at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.3 1.786 0.1
execute if score #rdfW tmp matches 2 at @a[tag=player,limit=1] run playsound minecraft:block.chain.hit hostile @a[tag=player] ~ ~ ~ 0.9 1.785 0.3
execute if score #rdfW tmp matches 2 at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.3 1.995 0.1
