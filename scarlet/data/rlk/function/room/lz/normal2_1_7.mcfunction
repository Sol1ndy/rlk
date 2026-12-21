# 구역 건설 (normal2_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 1 10 200 4 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 15 0 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 5 0 202 7 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 202 13 0 205 15 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 15 19 210 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 202 1 19 202 2 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 201 16 19 203 17 minecraft:calcite
execute if score #zs room matches 2 run fill 2 209 0 2 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 210 0 17 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 210 0 14 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 15 209 0 17 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 0 10 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 209 0 11 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 19 5 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 19 4 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 19 0 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill 6 209 19 9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 2 18 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 3 16 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 6 15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 12 18 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 3 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 3 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 5 17 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 6 16 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 6 16 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 18 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 10 18 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 18 203 5 18 203 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 6 17 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 17 203 6 17 203 9 minecraft:podzol
execute if score #zs room matches 2 positioned 16 203 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 6 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 7 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 4 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 203 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 9 201 18 run function rlk:room/prop/fo_flower
return 3
