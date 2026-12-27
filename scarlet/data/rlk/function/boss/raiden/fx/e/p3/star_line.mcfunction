# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 별의 한 줄: 카메라에서 먼 쪽이 앞이 되게 돌려서 부른다
execute store result score #rdfA tmp run data get entity @s Rotation[0]
execute store result score #rdfC tmp run data get entity @a[tag=player,limit=1] Rotation[0]
scoreboard players operation #rdfA tmp -= #rdfC tmp
scoreboard players add #rdfA tmp 450
scoreboard players set #rdfC tmp 360
scoreboard players operation #rdfA tmp %= #rdfC tmp
execute if score #rdfA tmp matches ..180 run function rlk:boss/raiden/fx/e/p3/star_go
execute if score #rdfA tmp matches 181.. rotated ~180 0 run function rlk:boss/raiden/fx/e/p3/star_go
