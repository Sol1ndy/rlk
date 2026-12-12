# 구역 건설 (levelup2_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 4 200 -13 6 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 7 200 -2 10 200 -1 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 11 200 15 12 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 -7 0 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 -8 0 210 -8 minecraft:oak_log
execute if score #zs room matches 3 run fill 0 201 -7 0 210 -7 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 210 -9 19 210 -5 minecraft:stone
execute if score #zs room matches 3 run fill 19 209 -2 19 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 -12 19 205 -10 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 202 -18 19 204 -17 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 204 -20 15 205 -20 minecraft:stone
execute if score #zs room matches 3 run fill 1 209 -20 6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 2 210 -20 4 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 205 7 0 208 11 minecraft:stone
execute if score #zs room matches 3 run fill 0 209 8 0 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 205 19 0 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 0 201 11 0 210 11 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 210 7 0 210 11 minecraft:stone
execute if score #zs room matches 4 run fill 0 206 12 0 207 16 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 0 19 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 19 19 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 2 19 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 8 19 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 3 19 208 7 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 201 19 5 203 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 210 19 16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 206 19 14 207 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 201 19 14 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 16 201 -15 16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -14 15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -14 18 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -11 17 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -6 14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 1 16 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 2 18 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 5 15 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 6 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 6 17 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 7 18 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 8 18 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 9 4 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 10 3 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 10 5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 12 18 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 13 17 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 14 8 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 14 16 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 15 8 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 15 15 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 17 6 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 18 7 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -7 17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -7 17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -6 16 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -6 16 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -5 15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -5 15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -4 16 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -4 16 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 0 18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 0 18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 6 15 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 6 15 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 7 16 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 17 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 8 17 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 9 18 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 9 18 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 11 3 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 11 3 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 12 4 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 12 4 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 12 16 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 12 16 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 14 5 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 14 5 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 15 6 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 15 6 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -5 18 202 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 16 203 -5 18 203 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -4 18 202 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 203 -4 18 203 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 9 16 202 11 minecraft:dirt
execute if score #zs room matches 4 run fill 16 203 9 16 203 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -11 18 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 18 208 -11 18 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 2 207 9 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 208 8 2 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -10 18 207 -6 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 -10 18 208 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 6 3 207 7 minecraft:stone
execute if score #zs room matches 4 run fill 1 208 6 3 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 8 3 207 9 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 8 3 208 9 minecraft:podzol
execute if score #zs room matches 4 positioned 1 201 -8 run function rlk:room/prop/f_log_z
execute if score #zs room matches 4 positioned 15 202 -14 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 4 positioned 3 203 12 run function rlk:room/prop/f_log_z
execute if score #zs room matches 4 positioned 7 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 15 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 11 201 -1 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 12 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 2 201 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 8 201 -14 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 11 201 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 12 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned 2 203 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned 13 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 18 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 17 202 -9 run function rlk:room/prop/f_petal
return 5
