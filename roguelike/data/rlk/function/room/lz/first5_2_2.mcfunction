# 구역 건설 (first5_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 14 34 200 17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 30 200 14 34 200 16 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 209 14 20 210 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 0 20 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 210 8 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 10 20 204 11 minecraft:stone
execute if score #zs room matches 2 run fill 39 202 6 39 203 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 201 7 39 210 7 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 209 11 39 210 12 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 9 39 210 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 30 201 0 30 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 26 209 0 27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 205 0 27 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 37 210 0 37 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 205 0 27 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 201 0 31 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 21 209 19 26 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 206 19 35 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 32 205 19 34 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 33 201 19 33 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 25 201 1 34 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 2 34 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 3 32 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 4 32 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 4 37 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 5 36 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 6 35 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 1 24 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 1 24 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 4 34 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 33 208 4 34 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 1 38 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 35 208 1 38 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 3 34 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 3 34 208 3 minecraft:podzol
execute if score #zs room matches 2 positioned 28 202 3 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 38 201 13 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 36 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 28 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 23 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 30 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 37 201 14 run function rlk:room/prop/f_flower
return 3
