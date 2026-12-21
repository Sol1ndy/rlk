# 구역 건설 (normal21_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -60 40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 54 200 -36 58 200 -35 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 -33 24 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 -24 25 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 -41 45 200 -40 minecraft:packed_mud
execute if score #zs room matches 5 run fill 22 200 -8 26 200 -6 minecraft:packed_mud
execute if score #zs room matches 5 run fill 31 200 -30 34 200 -28 minecraft:packed_mud
execute if score #zs room matches 5 run fill 40 200 -25 41 200 -23 minecraft:packed_mud
execute if score #zs room matches 5 run fill 23 200 -33 27 200 -32 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 -8 31 200 -7 minecraft:packed_mud
execute if score #zs room matches 5 run fill 51 200 -28 52 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 201 -31 20 210 -31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 201 -34 20 210 -34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 201 -23 20 203 -22 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -37 20 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -35 20 210 -31 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 -38 20 210 -38 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 22 210 -40 24 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 206 -40 30 206 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 30 202 -40 33 205 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 209 -40 37 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -13 20 203 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 208 -11 20 210 -11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 207 -20 20 207 -16 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -10 39 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -13 39 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -17 39 202 -13 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 -4 39 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -7 39 210 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 23 209 -1 25 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -1 22 203 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -50 40 210 -50 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 40 210 -54 40 210 -50 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 206 -58 59 208 -55 minecraft:andesite
execute if score #zs room matches 5 run fill 59 208 -47 59 210 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 202 -48 59 202 -46 minecraft:calcite
execute if score #zs room matches 5 run fill 48 204 -60 48 204 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 -38 59 210 -38 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 59 206 -29 59 207 -28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -32 59 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -28 59 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -33 59 201 -31 minecraft:calcite
execute if score #zs room matches 5 run fill 56 210 -21 58 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 41 205 -21 41 205 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 42 210 -21 46 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 44 201 -53 46 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -51 52 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -50 49 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -50 53 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -49 47 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -49 54 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -47 54 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -46 47 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -46 53 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -44 49 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -44 52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -43 50 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -41 42 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -39 37 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -39 39 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -34 35 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -33 45 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -32 45 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -31 37 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -31 44 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -30 40 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -30 45 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -29 39 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -29 45 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -28 44 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -28 46 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -21 31 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -20 32 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -19 28 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -19 33 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -18 34 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -17 34 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -12 27 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -11 33 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -52 45 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -52 45 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -50 50 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -50 50 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -49 49 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 -49 49 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -49 52 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 -49 52 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -47 47 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -47 47 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -47 53 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -47 53 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -39 38 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -39 38 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -38 37 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -38 37 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -36 35 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -36 35 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -33 39 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -33 39 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -32 42 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -32 42 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -31 40 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -31 40 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -30 43 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 -30 43 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -29 40 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -29 40 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -29 44 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 44 202 -29 44 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -19 30 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -19 30 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -18 31 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -18 31 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -17 32 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -17 32 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -13 29 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -13 29 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -12 28 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -12 28 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -12 30 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -12 30 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -52 44 201 -52 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 44 202 -52 44 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -52 46 201 -52 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 202 -52 46 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -51 45 202 -51 minecraft:dirt
execute if score #zs room matches 5 run fill 45 203 -51 45 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -13 30 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -13 30 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -51 44 202 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 44 203 -51 44 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -51 46 202 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 203 -51 46 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -50 41 203 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 41 204 -50 41 204 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -46 46 203 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 45 204 -46 46 204 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -50 46 203 -47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 42 204 -50 46 204 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -48 41 203 -45 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 41 204 -48 41 204 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -46 44 203 -45 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 42 204 -46 44 204 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -32 46 205 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 206 -32 46 206 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -31 45 205 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 45 206 -31 45 206 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -31 47 205 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 47 206 -31 47 206 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -39 35 206 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 33 207 -39 35 207 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -39 32 206 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 207 -39 32 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -38 35 206 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 207 -38 35 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -15 29 207 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 29 208 -15 29 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -15 30 207 -14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -15 30 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -14 29 207 -14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 208 -14 29 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 51 186 -41 57 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill 51 186 -30 57 199 -21 minecraft:stone
execute if score #zs room matches 7 run fill 39 186 -26 46 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 20 186 -9 25 199 -5 minecraft:stone
execute if score #zs room matches 9 run fill 27 186 -9 39 199 -5 minecraft:stone
execute if score #zs room matches 10 run fill 52 186 -40 56 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 52 187 -40 56 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 52 189 -40 56 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 52 186 -29 56 186 -22 minecraft:dirt
execute if score #zs room matches 10 run fill 52 187 -29 56 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 11 run fill 52 189 -29 56 201 -22 minecraft:air
execute if score #zs room matches 11 run fill 40 186 -25 45 186 -22 minecraft:dirt
execute if score #zs room matches 11 run fill 40 187 -25 45 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 11 run fill 40 189 -25 45 201 -22 minecraft:air
execute if score #zs room matches 11 run fill 21 186 -8 24 186 -6 minecraft:dirt
execute if score #zs room matches 11 run fill 21 187 -8 24 188 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 11 run fill 21 189 -8 24 201 -6 minecraft:air
execute if score #zs room matches 11 run fill 28 186 -8 38 186 -6 minecraft:dirt
execute if score #zs room matches 12 run fill 28 187 -8 38 188 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 12 run fill 28 189 -8 38 201 -6 minecraft:air
execute if score #zs room matches 12 positioned 55 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 12 positioned 31 201 -2 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 12 positioned 35 201 -16 run function rlk:room/prop/i_rock
execute if score #zs room matches 12 positioned 50 203 -45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 12 positioned 27 201 -23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 12 positioned 27 201 -8 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 12 positioned 46 201 -57 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 12 positioned 35 201 -28 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 12 positioned 49 201 -41 run function rlk:room/prop/i_rock
execute if score #zs room matches 12 positioned 38 201 -12 run function rlk:room/prop/i_pillar
execute if score #zs room matches 12 positioned 25 201 -9 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 12 positioned 32 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 12 positioned 54 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 12 positioned 38 201 -15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 12 positioned 21 201 -20 run function rlk:room/prop/i_pillar
execute if score #zs room matches 12 positioned 27 201 -16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 12 positioned 33 202 -13 run function rlk:room/prop/i_rock
execute if score #zs room matches 12 positioned 50 202 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 12 positioned 23 201 -18 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 12 positioned 56 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 57 201 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 12 positioned 57 201 -49 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 34 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 52 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 12 positioned 31 202 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 40 203 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 45 203 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 43 203 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 42 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 43 202 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 12 positioned 48 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 31 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 23 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 54 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 25 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 48 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 46 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 56 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 28 203 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 49 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 30 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 34 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 46 202 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 27 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 29 203 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 39 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 12 positioned 39 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 12 positioned 33 202 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 37 202 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 positioned 30 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 12 run setblock 30 208 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 30 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 30 209 -15 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 31 208 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 31 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 31 208 -37 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 32 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 32 208 -37 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 34 208 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 34 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 35 208 -37 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 46 207 -31 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 46 207 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 41 205 -50 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 12 run setblock 41 205 -45 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 12 run setblock 42 205 -50 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 12 run setblock 42 205 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 12 run setblock 43 205 -50 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 12 run setblock 43 205 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 12 run setblock 44 205 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 12 run setblock 45 205 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 12 run setblock 46 205 -49 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 12 run setblock 46 205 -48 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 12 run setblock 46 205 -47 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 12 run setblock 46 205 -46 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 12 run setblock 46 205 -45 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 13 positioned 47 201 -37 run function rlk:room/prop/i_sakura_big
return 13
