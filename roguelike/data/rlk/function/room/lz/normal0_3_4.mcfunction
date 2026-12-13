# 구역 건설 (normal0_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 28 200 -59 31 200 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 200 -35 25 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -28 26 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 23 200 -55 27 200 -54 minecraft:packed_mud
execute if score #zs room matches 4 run fill 20 203 -47 20 205 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -52 20 210 -52 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 205 -50 20 207 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -46 20 210 -46 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 209 -58 20 210 -58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 -56 39 207 -52 minecraft:andesite
execute if score #zs room matches 4 run fill 39 201 -49 39 201 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -53 39 209 -48 minecraft:andesite
execute if score #zs room matches 4 run fill 36 210 -60 38 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 -60 20 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 201 -60 35 201 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 35 201 -60 36 201 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -60 22 203 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -25 20 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -29 20 210 -29 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 201 -34 20 210 -34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 202 -27 20 204 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 20 209 -40 20 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -29 20 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 201 -21 35 201 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 38 208 -21 39 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 204 -21 21 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 31 207 -21 32 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 202 -21 25 203 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 26 210 -21 30 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 210 -35 59 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -32 59 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -28 59 202 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 47 201 -40 47 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 53 209 -40 55 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 45 204 -40 46 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 56 209 -40 59 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 208 -40 54 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 45 210 -21 46 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 205 -21 45 207 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 40 209 -21 44 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 210 -21 57 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 32 201 -55 34 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -45 26 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -44 25 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -41 25 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -40 24 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -40 33 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -39 23 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -39 28 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -39 34 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -39 51 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -38 27 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -38 29 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -38 35 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -37 26 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -36 31 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -36 35 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -36 58 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -35 30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -35 36 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -35 57 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -33 39 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -32 37 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -30 39 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -28 45 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -27 45 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -26 43 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -25 44 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -24 36 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -24 42 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -23 38 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -22 39 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -54 33 201 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -54 33 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -43 25 201 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -43 25 202 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -41 24 201 -41 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -41 24 202 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -40 23 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -40 23 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -39 52 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -39 52 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -39 58 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 -39 58 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -37 53 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 -37 53 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -37 57 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 -37 57 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -36 56 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 54 202 -36 56 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -30 38 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -30 38 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -29 36 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -29 36 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -28 39 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -28 39 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -27 43 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -27 43 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -26 42 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -26 42 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -24 41 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -24 41 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -54 32 201 -54 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 32 202 -54 32 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -54 34 201 -54 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 34 202 -54 34 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -39 57 202 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 53 203 -39 57 203 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -37 56 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 54 203 -37 56 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -52 32 202 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 32 203 -52 32 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -50 38 202 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 36 203 -50 38 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -48 35 202 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 33 203 -48 35 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -53 38 202 -53 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 32 203 -53 38 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -52 38 202 -51 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 203 -52 38 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -50 35 202 -49 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 32 203 -50 35 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -48 32 202 -48 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 32 203 -48 32 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -48 38 202 -48 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 36 203 -48 38 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 29 205 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 28 206 -23 29 206 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -23 33 205 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 33 206 -23 33 206 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -23 32 205 -22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 206 -23 32 206 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -22 33 205 -22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 206 -22 33 206 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -37 29 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 29 208 -37 29 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -33 49 207 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 48 208 -33 49 208 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -38 31 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -38 31 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -38 36 207 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 36 208 -38 36 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -37 35 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 35 208 -37 35 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -37 37 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 37 208 -37 37 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -36 30 207 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 208 -36 30 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -32 49 207 -32 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 208 -32 49 208 -32 minecraft:podzol
execute if score #zs room matches 5 positioned 46 201 -35 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 5 positioned 23 201 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 53 201 -28 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 35 202 -31 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 26 201 -51 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned 40 201 -32 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned 58 201 -27 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned 41 203 -27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 29 201 -47 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 5 positioned 34 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 42 201 -29 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 5 positioned 27 201 -48 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 38 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 27 201 -44 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned 33 201 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 24 201 -59 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 5 positioned 27 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 27 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 45 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 23 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 27 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 25 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 38 204 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 28 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 37 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 33 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 35 204 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 55 201 -30 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 39 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 41 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 22 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 28 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 44 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 37 203 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 47 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 49 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 24 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 47 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 31 201 -58 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 47 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 run setblock 28 207 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 29 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 -38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 207 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 31 207 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 32 207 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 36 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 49 209 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 49 209 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 32 204 -52 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 5 run setblock 32 204 -51 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 32 204 -50 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 32 204 -49 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 32 204 -48 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 5 run setblock 33 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 34 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 35 204 -53 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 5 run setblock 35 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 36 204 -53 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 36 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 37 204 -53 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 37 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 38 204 -53 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 5 run setblock 38 204 -48 minecraft:dark_oak_fence[west=true] keep
return 6
