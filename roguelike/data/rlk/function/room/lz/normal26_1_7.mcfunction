# 구역 건설 (normal26_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 210 -6 0 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -12 0 209 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -14 0 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 -14 19 205 -14 minecraft:calcite
execute if score #zs room matches 2 run fill 19 203 -5 19 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 206 -11 19 209 -9 minecraft:diorite
execute if score #zs room matches 2 run fill 19 209 -8 19 210 -5 minecraft:calcite
execute if score #zs room matches 2 run fill 19 202 -5 19 203 -4 minecraft:diorite
execute if score #zs room matches 2 run fill 1 203 -20 1 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 210 -20 12 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 209 -20 8 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 209 -1 14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 209 -1 15 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 209 -1 19 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 204 -1 8 204 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 4 201 -1 7 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 11 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -18 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -18 17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -17 10 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -17 18 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -15 14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -15 16 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -14 18 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -8 18 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -19 15 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -19 15 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -18 16 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -18 16 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -15 15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 -15 15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -12 18 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -12 18 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 17 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -11 17 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -19 10 206 -19 minecraft:calcite
execute if score #zs room matches 2 run fill 6 207 -19 10 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 5 206 -19 minecraft:diorite
execute if score #zs room matches 2 run fill 5 207 -19 5 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned 17 203 -9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 15 202 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 1 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 9 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 17 202 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 17 202 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 3 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 7 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 5 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 6 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 7 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 9 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 10 208 -19 minecraft:short_grass keep
return 3
