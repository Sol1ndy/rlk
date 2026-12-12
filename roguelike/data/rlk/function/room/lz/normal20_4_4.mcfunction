# 구역 건설 (normal20_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 3 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 5 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -29 200 23 -27 200 25 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 200 50 -38 200 53 minecraft:packed_mud
execute if score #zs room matches 5 run fill -31 200 55 -27 200 56 minecraft:packed_mud
execute if score #zs room matches 5 run fill -35 200 32 -31 200 34 minecraft:gravel
execute if score #zs room matches 5 run fill -36 200 21 -33 200 22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -39 200 55 -35 200 58 minecraft:gravel
execute if score #zs room matches 5 run fill -48 200 42 -47 200 43 minecraft:packed_mud
execute if score #zs room matches 5 run fill -55 200 53 -53 200 55 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 37 -34 200 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 208 40 -60 210 43 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 54 -60 210 54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 209 45 -60 210 50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 47 -60 210 50 minecraft:tuff
execute if score #zs room matches 5 run fill -60 209 49 -60 210 52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 201 40 -44 201 40 minecraft:calcite
execute if score #zs room matches 5 run fill -47 210 40 -46 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -53 206 40 -49 206 40 minecraft:tuff
execute if score #zs room matches 5 run fill -50 210 40 -45 210 40 minecraft:andesite
execute if score #zs room matches 5 run fill -59 201 40 -56 204 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 210 40 -55 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -57 210 59 -54 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 203 59 -48 206 59 minecraft:andesite
execute if score #zs room matches 5 run fill -42 205 59 -42 208 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -54 210 59 -51 210 59 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 59 -47 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -54 208 59 -52 208 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 209 28 -40 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 208 34 -40 210 38 minecraft:andesite
execute if score #zs room matches 5 run fill -40 201 27 -40 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 23 -40 210 23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 204 37 -21 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill -21 201 38 -21 201 38 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 209 20 -21 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 39 -21 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 201 20 -32 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -28 209 20 -26 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 210 20 -28 210 20 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 20 -29 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -29 202 20 -27 202 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 209 59 -24 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 59 -35 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 59 -40 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 209 43 -1 210 45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 42 -1 208 47 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 210 43 -1 210 46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 208 42 -1 210 44 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 47 -1 210 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 210 40 -11 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 209 40 -8 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 209 40 -13 210 40 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 40 -18 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -10 202 59 -9 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -18 201 59 -18 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -16 210 59 -15 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 210 59 -5 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 201 59 -9 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -14 210 59 -11 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 5 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill -24 201 24 -24 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 25 -23 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 26 -25 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 30 -25 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 31 -25 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 33 -23 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 36 -25 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 37 -26 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 38 -27 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 40 -29 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 41 -20 201 53 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 41 -11 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 42 -29 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 42 -8 201 43 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 43 -26 201 45 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 44 -25 201 52 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 44 -9 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 45 -21 201 53 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 46 -10 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 48 -16 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 50 -48 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 50 -17 201 51 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 51 -52 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 51 -48 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 52 -18 201 52 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 58 -49 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 36 -23 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 36 -23 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 37 -25 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 37 -25 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 38 -26 201 42 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 38 -26 202 42 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 41 -21 201 44 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 41 -21 202 44 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 41 -8 201 41 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 41 -8 202 41 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 42 -9 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 42 -9 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 43 -22 201 44 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 43 -22 202 44 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 44 -10 201 45 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 44 -10 202 45 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 51 -49 201 57 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 51 -49 202 57 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 58 -51 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 58 -51 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 38 -23 202 42 minecraft:dirt
execute if score #zs room matches 6 run fill -24 203 38 -23 203 42 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 40 -21 202 40 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 40 -21 203 40 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 41 -22 202 42 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 41 -22 203 42 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 29 -34 207 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -35 208 29 -34 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 34 -22 207 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -22 208 34 -22 208 39 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 57 -19 207 57 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -20 208 57 -19 208 57 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 30 -34 207 30 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 208 30 -34 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 31 -35 207 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 208 31 -35 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 57 -17 207 58 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -18 208 57 -17 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 58 -19 207 58 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -20 208 58 -19 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -46 186 40 -42 199 51 minecraft:stone
execute if score #zs room matches 7 run fill -60 186 42 -52 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -50 186 42 -45 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -43 186 42 -40 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -46 186 53 -42 199 59 minecraft:stone
execute if score #zs room matches 9 run fill -45 186 41 -43 186 50 minecraft:dirt
execute if score #zs room matches 9 run fill -45 187 41 -43 188 50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 9 run fill -59 186 43 -53 186 47 minecraft:dirt
execute if score #zs room matches 9 run fill -59 187 43 -53 188 47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 9 run fill -49 186 43 -46 186 47 minecraft:dirt
execute if score #zs room matches 9 run fill -49 187 43 -46 188 47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 10 run fill -42 186 43 -41 186 47 minecraft:dirt
execute if score #zs room matches 10 run fill -42 187 43 -41 188 47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 10 run fill -45 186 54 -43 186 58 minecraft:dirt
execute if score #zs room matches 10 run fill -45 187 54 -43 188 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 10 positioned -12 201 45 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 10 positioned -23 201 58 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -13 201 49 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -24 204 42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -57 201 51 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned -51 201 49 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -22 202 48 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -28 202 34 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -32 201 43 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -27 202 42 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned -38 201 49 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -35 201 34 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -11 201 52 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -15 201 51 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -40 201 53 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -9 202 46 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -37 201 36 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -23 202 52 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -43 201 53 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -19 201 45 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -24 203 44 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -31 201 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -20 202 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -12 201 51 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -16 202 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -26 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -24 202 50 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -36 201 40 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -22 201 30 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -58 201 49 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -34 201 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -24 202 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -29 201 24 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -28 202 39 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -30 202 41 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -47 201 41 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -38 201 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -26 201 46 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -36 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -37 201 39 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -49 201 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -41 201 57 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -36 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -10 203 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -33 201 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -49 201 49 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -22 202 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -12 201 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -11 202 47 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -46 201 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -40 201 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -22 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -37 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -37 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock -36 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -35 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -35 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 37 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 209 38 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 209 39 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -20 209 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 209 57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -18 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -39 201 51 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned -38 201 54 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned -37 201 55 run function rlk:room/prop/i_petal
return 11
