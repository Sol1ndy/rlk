# 구역 건설 (levelup10_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 27 200 -48 30 200 -46 minecraft:gravel
execute if score #zs room matches 5 run fill 32 200 -46 36 200 -43 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 -38 30 200 -37 minecraft:packed_mud
execute if score #zs room matches 5 run fill 39 200 -59 43 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 27 200 -49 30 200 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 -51 47 200 -48 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 200 -27 51 200 -26 minecraft:gravel
execute if score #zs room matches 5 run fill 20 210 -56 20 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 -51 20 210 -49 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -54 20 210 -53 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 201 -60 33 201 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 202 -60 35 203 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 31 205 -60 31 208 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 20 204 -29 20 206 -25 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -27 20 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 207 -21 33 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 210 -21 28 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 22 201 -21 22 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 59 210 -51 59 210 -50 minecraft:andesite
execute if score #zs room matches 5 run fill 59 204 -56 59 207 -56 minecraft:calcite
execute if score #zs room matches 5 run fill 59 208 -53 59 209 -49 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 -46 59 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 210 -60 52 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -60 46 202 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 49 201 -60 53 201 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 204 -60 57 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 52 201 -60 52 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 47 209 -60 49 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -30 59 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 -38 59 207 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 59 206 -26 59 209 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 59 202 -33 59 202 -30 minecraft:calcite
execute if score #zs room matches 5 run fill 59 201 -33 59 202 -28 minecraft:andesite
execute if score #zs room matches 5 run fill 42 210 -21 43 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 201 -21 52 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 41 205 -21 41 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 43 210 -21 45 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 45 201 -21 45 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 52 201 -21 52 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 21 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -56 29 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -46 55 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -45 54 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -44 52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -43 50 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -43 58 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -42 49 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -42 51 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -41 48 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -41 58 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -37 45 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -36 58 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 41 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -34 34 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -34 42 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -34 57 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -31 33 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -31 43 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -27 31 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -26 32 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -25 27 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -25 31 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -25 33 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -24 26 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -24 34 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -23 25 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -45 55 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -45 55 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -44 54 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -44 54 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -43 57 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 56 202 -43 57 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -42 52 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -42 52 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -42 58 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -42 58 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -41 51 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -41 51 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -39 50 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 -39 50 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -39 58 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -39 58 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -36 46 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 -36 46 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -26 37 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -26 37 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -25 30 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -25 30 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 27 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -24 27 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -24 31 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -24 31 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -23 26 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -23 26 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -23 32 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -23 32 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -37 46 201 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -35 46 201 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 46 202 -35 46 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -26 36 201 -26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 202 -26 36 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -26 38 201 -26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 38 202 -26 38 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -37 47 202 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 47 203 -37 47 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -36 52 202 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 51 203 -36 52 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -34 50 202 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 48 203 -34 50 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -32 47 202 -32 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 47 203 -32 47 203 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -25 35 202 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 35 203 -25 35 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -22 39 202 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 39 203 -22 39 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -37 52 202 -37 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 48 203 -37 52 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -36 50 202 -35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 48 203 -36 50 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -34 47 202 -33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 47 203 -34 47 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 52 202 -32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 48 203 -32 52 203 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -25 39 202 -23 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 203 -25 39 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -22 38 202 -22 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 35 203 -22 38 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -28 55 206 -28 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 54 207 -28 55 207 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -38 34 206 -37 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 207 -38 34 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 206 -36 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 32 207 -37 32 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -36 33 206 -36 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 207 -36 33 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -32 31 206 -31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 207 -32 31 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -30 56 206 -29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 55 207 -30 56 207 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -29 54 206 -29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 54 207 -29 54 207 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -46 58 207 -44 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 57 208 -46 58 208 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -44 56 207 -44 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 56 208 -44 56 208 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -40 22 207 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 21 208 -40 22 208 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -48 58 207 -47 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 56 208 -48 58 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -46 56 207 -45 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 56 208 -46 56 208 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 31 186 -60 40 199 -53 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 -52 33 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill 32 186 -59 39 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 32 187 -59 39 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 32 189 -59 39 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 27 186 -51 32 186 -45 minecraft:dirt
execute if score #zs room matches 9 run fill 27 187 -51 32 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 27 189 -51 32 201 -45 minecraft:air
execute if score #zs room matches 10 positioned 26 201 -30 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 10 positioned 53 201 -53 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 10 positioned 52 201 -48 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned 46 201 -46 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned 43 201 -24 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned 52 203 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 39 201 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 201 -41 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 58 201 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 55 203 -34 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 43 201 -53 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 36 202 -30 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned 26 201 -34 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned 32 201 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 201 -37 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 56 203 -41 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned 38 201 -46 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned 35 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 45 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 24 201 -47 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 48 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 50 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 54 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 24 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 45 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 47 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 39 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 31 202 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 38 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 51 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 34 201 -40 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 32 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 28 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 54 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 24 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 39 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 25 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 42 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 50 202 -40 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 48 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 51 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 23 201 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 58 202 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 55 203 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 31 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 54 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 46 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 23 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 23 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 48 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 22 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 57 203 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock 21 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -40 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 30 208 -32 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 30 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 208 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 208 -31 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 32 208 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 55 208 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 55 208 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 55 208 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 56 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 209 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 209 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 209 -44 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 56 208 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 57 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 58 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 58 209 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 58 209 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 35 204 -25 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock 35 204 -24 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 35 204 -23 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 35 204 -22 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 10 run setblock 39 204 -25 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock 39 204 -24 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 39 204 -23 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 39 204 -22 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 10 run setblock 47 204 -34 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock 47 204 -33 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 47 204 -32 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 10 run setblock 48 204 -37 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock 48 204 -32 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 49 204 -37 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 10 run setblock 49 204 -32 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 50 204 -32 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 51 204 -32 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 52 204 -33 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock 52 204 -32 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 11 positioned 51 201 -51 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned 40 202 -29 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned 42 201 -49 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned 42 201 -49 run function rlk:room/prop/i_petal
return 11
