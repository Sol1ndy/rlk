# 구역 건설 (first10_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -15 15 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 200 -9 15 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -8 0 210 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 -10 0 208 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -9 0 205 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 207 -13 0 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -18 0 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 -3 0 210 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 -16 19 210 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -5 19 202 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 -18 19 209 -16 minecraft:stone
execute if score #zs room matches 2 run fill 1 209 -20 4 209 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 16 209 -20 18 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 209 -20 12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 210 -20 9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 209 -20 14 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 209 -1 13 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 14 201 -1 14 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 14 209 -1 14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 203 -1 7 204 -1 minecraft:stone
execute if score #zs room matches 2 run fill 15 201 -1 15 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 12 202 -1 14 202 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 12 201 -5 13 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -4 11 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 18 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 12 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -3 18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -3 18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 16 205 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 15 206 -19 16 206 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -19 14 205 -19 minecraft:stone
execute if score #zs room matches 2 run fill 13 206 -19 14 206 -19 minecraft:podzol
execute if score #zs room matches 2 positioned 8 201 -16 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned 18 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 1 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 5 201 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 17 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 9 201 -4 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 11 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 15 201 -13 run function rlk:room/prop/f_flower
return 3
