# 구역 건설 (boss6_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 4 6 200 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 7 0 207 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 201 10 0 210 10 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 207 14 0 207 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 7 0 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 202 7 0 204 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 13 19 210 15 minecraft:stone
execute if score #zs room matches 2 run fill 19 208 3 19 209 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 6 19 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 9 19 210 9 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 206 4 19 207 5 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 204 0 5 207 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 4 202 0 7 202 0 minecraft:stone
execute if score #zs room matches 2 run fill 14 210 0 14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 203 19 1 203 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 16 209 19 18 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 5 208 19 6 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 206 19 19 208 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 201 19 5 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 11 203 19 13 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 18 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 6 15 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 11 16 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 11 18 206 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 207 11 18 207 13 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 12 17 206 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 17 207 12 17 207 13 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 11 17 206 11 minecraft:stone
execute if score #zs room matches 2 run fill 17 207 11 17 207 11 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 13 4 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 13 4 208 14 minecraft:podzol
execute if score #zs room matches 2 positioned 11 201 18 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 16 201 15 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned 5 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 6 201 13 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 1 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 6 201 8 run function rlk:room/prop/f_grass
return 3
