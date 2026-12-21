# 구역 건설 (boss5_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -49 200 13 -45 200 14 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 200 29 -42 200 31 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -30 200 19 -26 200 21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -56 200 33 -55 200 34 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 200 5 -28 200 8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -59 200 24 -58 200 27 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 200 29 -34 200 32 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -34 200 16 -33 200 18 minecraft:moss_block
execute if score #zs room matches 5 run fill -53 200 15 -52 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -46 200 4 -42 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -47 200 14 -44 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -25 200 29 -24 200 30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -43 200 19 -39 200 22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -60 204 17 -60 207 19 minecraft:stone
execute if score #zs room matches 5 run fill -60 207 9 -60 210 9 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 9 -60 210 9 minecraft:oak_log
execute if score #zs room matches 5 run fill -55 206 0 -53 209 0 minecraft:stone
execute if score #zs room matches 5 run fill -55 202 0 -50 205 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -51 207 0 -46 210 0 minecraft:stone
execute if score #zs room matches 5 run fill -60 209 0 -57 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -49 209 0 -47 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 32 -60 210 32 minecraft:oak_log
execute if score #zs room matches 5 run fill -60 203 33 -60 203 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -60 202 22 -60 204 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -55 203 39 -51 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 201 39 -46 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill -55 201 39 -55 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill -58 207 39 -58 207 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -57 207 39 -54 210 39 minecraft:stone
execute if score #zs room matches 5 run fill -49 209 39 -44 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 12 -21 210 15 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 6 -21 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 3 -21 210 3 minecraft:oak_log
execute if score #zs room matches 5 run fill -30 201 0 -30 201 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 201 0 -26 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill -37 210 0 -34 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 210 0 -33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 202 0 -28 204 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 202 28 -21 205 28 minecraft:stone
execute if score #zs room matches 5 run fill -21 210 35 -21 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 21 -21 203 22 minecraft:stone
execute if score #zs room matches 5 run fill -21 201 29 -21 202 31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 208 26 -21 208 27 minecraft:stone
execute if score #zs room matches 5 run fill -35 202 39 -31 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 210 39 -32 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 209 39 -23 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -31 210 39 -31 210 39 minecraft:stone
execute if score #zs room matches 5 run fill -25 207 39 -25 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 204 39 -23 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 positioned -48 201 7 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -56 201 24 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -57 201 29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -44 201 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -26 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -58 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -24 201 13 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -26 201 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -50 201 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 201 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -45 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -35 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -44 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -36 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -40 201 6 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -49 201 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -54 201 14 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -26 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -32 201 32 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -56 201 29 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -24 201 33 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -39 201 34 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -48 201 1 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -40 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -26 201 10 run function rlk:room/prop/f_flower
return 6
