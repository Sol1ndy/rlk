# 구역 건설 (first6_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 -23 28 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 21 200 -34 22 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 34 200 -31 37 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 -28 20 210 -28 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 201 -22 20 202 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -34 20 210 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 201 -25 20 202 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 206 -31 39 207 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -38 39 210 -38 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 209 -34 39 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 203 -36 39 206 -32 minecraft:stone
execute if score #zs room matches 2 run fill 33 209 -40 33 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 202 -40 32 202 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 201 -40 22 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 30 201 -40 30 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 37 207 -21 38 208 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 23 209 -21 23 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 201 -21 29 203 -21 minecraft:stone
execute if score #zs room matches 2 run fill 30 201 -21 32 201 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 26 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 35 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -38 25 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -38 35 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 -37 24 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -37 36 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -34 25 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -34 35 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 28 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -38 28 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -38 34 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 32 202 -38 34 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -37 27 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -37 27 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -37 34 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -37 34 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -36 25 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 -36 25 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -36 35 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -36 35 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -38 31 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 29 203 -38 31 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -37 28 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 203 -37 28 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -37 32 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 32 203 -37 32 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -39 38 206 -37 minecraft:stone
execute if score #zs room matches 2 run fill 38 207 -39 38 207 -37 minecraft:podzol
execute if score #zs room matches 2 positioned 23 201 -26 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 28 203 -39 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 29 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 34 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 22 201 -29 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 21 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 27 203 -39 run function rlk:room/prop/f_flower
return 3
