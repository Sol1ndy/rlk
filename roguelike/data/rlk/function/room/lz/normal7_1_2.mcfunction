# 구역 건설 (normal7_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 13 14 200 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 200 5 16 200 8 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 200 12 15 200 13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 206 9 0 207 13 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 11 0 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 1 0 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 7 0 210 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 0 0 210 5 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 13 0 201 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 12 19 210 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 15 19 210 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 1 19 209 1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 2 19 210 2 minecraft:oak_log
execute if score #zs room matches 2 run fill 6 201 0 11 201 0 minecraft:stone
execute if score #zs room matches 2 run fill 15 205 0 18 206 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 10 201 0 10 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 204 0 5 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 209 0 14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 210 19 9 210 19 minecraft:stone
execute if score #zs room matches 2 run fill 13 209 19 17 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 19 13 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 17 202 19 19 202 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 1 3 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 3 2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 1 2 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 1 2 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 2 1 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 2 1 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 1 1 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 1 1 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 10 18 207 11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 208 10 18 208 11 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 8 18 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 8 18 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 17 207 11 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 10 17 208 11 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 7 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 16 201 4 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned 12 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 14 201 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 14 201 5 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 5 201 4 run function rlk:room/prop/f_grass
return 3
