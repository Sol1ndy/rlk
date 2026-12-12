# 구역 건설 (normal16_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 210 13 0 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 203 13 0 203 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 6 0 210 6 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 205 19 0 208 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 205 14 0 208 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 203 4 19 203 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 9 19 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 210 14 19 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 5 19 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 14 19 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 203 0 16 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 208 0 18 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 14 204 0 19 204 0 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 19 17 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 1 210 19 4 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 205 19 18 208 19 minecraft:stone
execute if score #zs room matches 2 run fill 6 201 19 6 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 13 201 1 14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 7 16 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 1 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 1 18 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 10 18 207 10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 208 10 18 208 10 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 7 18 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 7 18 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 17 207 10 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 10 17 208 10 minecraft:podzol
execute if score #zs room matches 2 positioned 16 201 14 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 10 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 15 203 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 16 203 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 16 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 8 201 10 run function rlk:room/prop/f_grass
return 3
