# 구역 건설 (levelup10_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 35 35 200 36 minecraft:calcite
execute if score #zs room matches 2 run fill 29 200 26 33 200 28 minecraft:gravel
execute if score #zs room matches 2 run fill 20 210 28 20 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 35 20 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 26 20 201 31 minecraft:diorite
execute if score #zs room matches 2 run fill 20 210 27 20 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 31 20 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 21 39 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 22 39 210 25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 38 39 202 39 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 210 37 39 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 32 39 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 37 39 202 38 minecraft:diorite
execute if score #zs room matches 2 run fill 24 210 20 27 210 20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 34 206 20 36 209 20 minecraft:calcite
execute if score #zs room matches 2 run fill 31 207 20 35 210 20 minecraft:calcite
execute if score #zs room matches 2 run fill 25 209 39 26 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 39 21 210 39 minecraft:calcite
execute if score #zs room matches 2 run fill 31 209 39 34 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 30 201 21 31 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 24 21 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 24 29 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 25 28 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 27 22 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 34 23 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 21 24 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 21 24 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 21 29 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 21 29 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 22 27 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 22 27 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 24 24 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 24 24 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 24 28 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 24 28 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 25 25 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 25 25 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 21 27 207 21 minecraft:calcite
execute if score #zs room matches 2 run fill 27 208 21 27 208 21 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 21 26 207 21 minecraft:diorite
execute if score #zs room matches 2 run fill 25 208 21 26 208 21 minecraft:podzol
execute if score #zs room matches 2 positioned 34 201 23 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 38 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 30 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 28 203 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 33 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 32 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 36 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 25 209 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 26 209 21 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 27 209 21 minecraft:birch_leaves[persistent=true] keep
return 3
