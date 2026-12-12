# 구역 건설 (levelup3_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -34 200 27 -30 200 28 minecraft:gravel
execute if score #zs room matches 2 run fill -36 200 21 -32 200 23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 210 32 -40 210 35 minecraft:diorite
execute if score #zs room matches 2 run fill -40 207 23 -40 207 26 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 22 -40 210 22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 20 -40 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 34 -40 209 37 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 209 24 -40 210 24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 36 -21 205 36 minecraft:calcite
execute if score #zs room matches 2 run fill -21 209 22 -21 209 24 minecraft:calcite
execute if score #zs room matches 2 run fill -21 209 32 -21 210 32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 28 -21 202 30 minecraft:prismarine
execute if score #zs room matches 2 run fill -21 205 32 -21 207 35 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 32 -21 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 20 -36 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 210 20 -24 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -28 204 20 -27 206 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 201 39 -26 201 39 minecraft:diorite
execute if score #zs room matches 2 run fill -28 202 39 -24 204 39 minecraft:calcite
execute if score #zs room matches 2 run fill -34 204 39 -32 206 39 minecraft:calcite
execute if score #zs room matches 2 run fill -34 207 39 -32 210 39 minecraft:diorite
execute if score #zs room matches 2 run fill -40 210 39 -38 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 205 39 -23 208 39 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -25 201 30 -24 201 31 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 31 -22 201 32 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 32 -25 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 33 -22 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 35 -26 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 36 -30 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 32 -24 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 32 -24 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 33 -23 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 33 -23 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 34 -22 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 34 -22 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 35 -25 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -25 202 35 -25 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 36 -26 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 36 -26 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 37 -26 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 37 -26 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 37 -27 207 38 minecraft:calcite
execute if score #zs room matches 2 run fill -31 208 37 -27 208 38 minecraft:podzol
execute if score #zs room matches 2 positioned -35 201 30 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -24 203 38 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -22 202 33 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -23 201 30 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -39 201 36 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -31 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -26 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -38 201 24 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -31 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -29 201 24 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -39 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -27 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -27 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -22 202 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -35 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -31 209 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -30 209 37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -30 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -29 209 37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -28 209 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -27 209 37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -27 209 38 minecraft:birch_leaves[persistent=true] keep
return 3
