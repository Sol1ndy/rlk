# 구역 건설 (normal14_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 33 200 -28 34 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 -30 33 200 -27 minecraft:packed_mud
execute if score #zs room matches 5 run fill 7 200 -36 11 200 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 -42 38 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 209 -53 0 210 -49 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 -44 0 207 -42 minecraft:andesite
execute if score #zs room matches 5 run fill 0 201 -57 0 210 -57 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 202 -60 0 203 -58 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 -59 0 210 -59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -55 0 209 -53 minecraft:calcite
execute if score #zs room matches 5 run fill 6 204 -60 11 206 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 7 204 -60 7 204 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 5 205 -60 9 207 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 201 -60 9 204 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 206 -26 0 209 -25 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 -29 0 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -26 0 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 209 -40 0 210 -36 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 -25 0 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -33 0 202 -30 minecraft:andesite
execute if score #zs room matches 5 run fill 4 206 -21 9 206 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 14 209 -21 16 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 210 -21 5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 201 -21 6 202 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -42 39 210 -42 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 206 -43 39 208 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 39 208 -54 39 210 -54 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 -46 39 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 202 -60 22 204 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 28 209 -60 32 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 24 201 -60 24 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 34 209 -60 34 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 201 -60 37 202 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 36 210 -60 37 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 39 204 -26 39 204 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -30 39 201 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 21 210 -21 22 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 204 -21 36 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -21 39 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 9 201 -59 10 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 19 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -59 25 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -59 32 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -58 8 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -58 20 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -57 9 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -57 19 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -55 29 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -55 31 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -55 35 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -54 10 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -54 18 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -54 28 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -54 34 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -54 38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -53 33 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -52 17 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -50 16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -50 19 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -50 32 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -48 37 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -47 38 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -36 15 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -35 25 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -34 25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -33 14 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -32 13 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -32 25 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -31 14 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -31 20 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -30 24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -29 16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -29 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -28 17 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -28 23 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -27 24 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -26 17 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -24 18 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -59 17 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill 11 202 -59 17 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -59 30 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -59 30 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -57 10 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill 10 202 -57 10 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -57 18 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 -57 18 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -55 11 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill 11 202 -55 11 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -55 17 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 -55 17 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -53 13 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill 12 202 -53 13 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -53 38 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -53 38 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -52 15 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 -52 15 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -52 36 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -52 36 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -51 35 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -51 35 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -50 33 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -50 33 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -49 20 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 -49 20 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -48 38 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -48 38 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -34 19 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 -34 19 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -33 15 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 -33 15 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -32 14 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 -32 14 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -32 20 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 -32 20 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -29 17 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 -29 17 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -50 15 201 -50 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 15 202 -50 15 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -50 20 201 -50 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 20 202 -50 20 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -48 20 201 -48 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 20 202 -48 20 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -52 14 202 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 203 -52 14 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -50 26 202 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 24 203 -50 26 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -48 23 202 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 21 203 -48 23 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -52 11 202 -49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 10 203 -52 11 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -51 27 202 -51 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 21 203 -51 27 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -50 14 202 -49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 12 203 -50 14 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -50 23 202 -49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 21 203 -50 23 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -50 27 202 -48 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 203 -50 27 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -48 26 202 -48 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 203 -48 26 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -54 29 206 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 29 207 -54 29 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -45 9 206 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 8 207 -45 9 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 29 206 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 207 -24 29 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -55 30 206 -53 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 207 -55 30 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -54 31 206 -54 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 31 207 -54 31 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -44 9 206 -44 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 8 207 -44 9 207 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -24 26 206 -22 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 25 207 -24 26 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -57 38 207 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 36 208 -57 38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -54 13 207 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 208 -54 13 208 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -24 23 207 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 21 208 -24 23 208 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -56 38 207 -55 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 208 -56 38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -55 13 207 -55 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 12 208 -55 13 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -54 36 207 -53 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 35 208 -54 36 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -53 34 207 -52 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 34 208 -53 34 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -52 35 207 -52 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 35 208 -52 35 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -36 28 207 -35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 -36 28 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -29 14 207 -28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 13 208 -29 14 208 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -24 20 207 -22 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 19 208 -24 20 208 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 -24 24 207 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 24 208 -24 24 208 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 -22 23 207 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 21 208 -22 23 208 -22 minecraft:podzol
execute if score #zs room matches 7 positioned 5 201 -52 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 7 positioned 33 201 -29 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 7 positioned 13 201 -41 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned 35 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 3 201 -43 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 34 201 -47 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 26 201 -31 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 7 positioned 33 201 -42 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 7 positioned 26 203 -59 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 18 201 -46 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 11 201 -43 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned 7 201 -32 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 10 201 -33 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned 8 201 -36 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 25 201 -43 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 30 201 -47 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 3 201 -56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 13 202 -33 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 15 201 -45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 27 201 -40 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 38 203 -50 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 6 201 -59 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 31 202 -59 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 22 204 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 7 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 5 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 11 203 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 6 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 34 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 11 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 10 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 5 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 36 201 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 11 203 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 17 203 -34 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 34 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 9 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 6 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 15 203 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 13 201 -22 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 22 204 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 36 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 1 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 10 201 -41 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 25 201 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 8 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 26 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 8 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 3 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 5 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 13 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 24 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 18 202 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock 8 208 -45 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 8 208 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 9 208 -45 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 208 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 12 209 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 209 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 19 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 19 209 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 19 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 209 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 21 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 208 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 208 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 26 208 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 208 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 208 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 208 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 209 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 208 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 29 208 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 30 208 -53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 208 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 209 -52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 209 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 209 -53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 209 -53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 10 204 -52 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock 10 204 -51 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 10 204 -50 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 10 204 -49 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 11 204 -49 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 12 204 -49 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 13 204 -49 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 14 204 -49 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 21 204 -51 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 22 204 -51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 22 204 -48 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 23 204 -51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 23 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 24 204 -51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 24 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 25 204 -51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 25 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 26 204 -51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 26 204 -48 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 27 204 -51 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 27 204 -50 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 27 204 -49 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 27 204 -48 minecraft:dark_oak_fence[west=true,north=true] keep
return 8
