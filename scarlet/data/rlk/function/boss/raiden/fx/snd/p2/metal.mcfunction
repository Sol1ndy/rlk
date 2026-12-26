# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 갑주를 때린 쇳소리(살 소리를 덮는다)
scoreboard players add #rdfW tmp 1
execute unless score #rdfW tmp matches 0..3 run scoreboard players set #rdfW tmp 0
execute if score #rdfW tmp matches 0 run playsound minecraft:block.netherite_block.hit hostile @a[tag=player] ~ ~ ~ 0.7 1.5 0.23
execute if score #rdfW tmp matches 0 run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 0.9 1 0.3
execute if score #rdfW tmp matches 1 run playsound minecraft:block.netherite_block.hit hostile @a[tag=player] ~ ~ ~ 0.7 1.335 0.23
execute if score #rdfW tmp matches 1 run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 0.9 0.89 0.3
execute if score #rdfW tmp matches 2 run playsound minecraft:block.netherite_block.hit hostile @a[tag=player] ~ ~ ~ 0.7 1.59 0.23
execute if score #rdfW tmp matches 2 run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 0.9 1.06 0.3
execute if score #rdfW tmp matches 3 run playsound minecraft:block.netherite_block.hit hostile @a[tag=player] ~ ~ ~ 0.7 1.41 0.23
execute if score #rdfW tmp matches 3 run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 0.9 0.94 0.3
