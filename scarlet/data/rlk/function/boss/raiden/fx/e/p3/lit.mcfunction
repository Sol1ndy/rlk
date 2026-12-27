# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 별의 한 줄: 밝은 그림으로(나이 = 가지 + 6)
execute store result score #rdfO tmp run data get entity @s item.count
scoreboard players add #rdfO tmp 6
execute store result entity @s item.count int 1 run scoreboard players get #rdfO tmp
tag @s add rlk_rd_sl
