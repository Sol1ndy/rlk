# 구역 건설 (levelup6_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -41 58 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -31 31 200 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 54 200 -55 58 200 -54 minecraft:packed_mud
execute if score #zs room matches 4 run fill 21 200 -55 22 200 -53 minecraft:packed_mud
execute if score #zs room matches 4 run fill 35 200 -28 36 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 54 200 -53 57 200 -52 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -47 31 200 -45 minecraft:packed_mud
execute if score #zs room matches 4 run fill 31 200 -33 32 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill 47 200 -57 48 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 209 -56 20 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -56 20 210 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -56 20 202 -56 minecraft:calcite
execute if score #zs room matches 4 run fill 20 204 -52 20 205 -51 minecraft:andesite
execute if score #zs room matches 4 run fill 29 201 -60 29 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 30 201 -60 30 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 23 207 -60 24 208 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 20 201 -33 20 203 -32 minecraft:andesite
execute if score #zs room matches 4 run fill 20 201 -28 20 203 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 20 206 -35 20 209 -31 minecraft:andesite
execute if score #zs room matches 4 run fill 39 203 -36 39 203 -31 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 201 -31 39 202 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 39 209 -37 39 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 207 -21 29 209 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 25 209 -21 29 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 207 -21 31 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 201 -21 21 201 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 20 206 -21 21 209 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 31 210 -21 31 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -47 59 203 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 -54 59 210 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -41 59 210 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 48 209 -60 52 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 209 -60 52 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 201 -60 48 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 40 201 -60 41 203 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 -41 41 210 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 202 -41 43 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 51 206 -41 53 208 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 203 -41 51 203 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 23 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -56 28 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -51 36 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -51 58 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -50 35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -50 39 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -50 51 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -50 58 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -49 39 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -48 40 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -48 53 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -47 53 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -46 41 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -46 58 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -45 40 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -45 56 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -44 32 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -43 27 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -43 37 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -43 39 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -42 24 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -42 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -42 38 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -41 22 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -41 30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -40 23 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -40 29 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -39 21 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -36 23 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -36 29 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -35 28 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -34 27 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -33 27 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -28 23 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -26 23 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -50 36 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -50 36 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -49 38 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -49 38 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -48 39 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -48 39 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -47 39 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 -47 39 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -46 40 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -46 40 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -45 35 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 35 202 -45 35 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -45 58 201 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 -45 58 202 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -44 34 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -44 34 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -44 38 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -44 38 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -43 38 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -43 38 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -41 27 201 -38 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 -41 27 202 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -40 24 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -40 24 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -40 28 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 -40 28 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -39 23 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 -39 23 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -39 29 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 -39 29 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -37 27 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 -37 27 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -35 26 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 -35 26 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -26 22 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -26 22 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -48 37 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 37 203 -48 37 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -47 38 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 38 203 -47 38 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -45 36 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 36 203 -45 36 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -57 32 206 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 32 207 -57 32 207 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -57 33 206 -56 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 33 207 -57 33 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -56 32 206 -56 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 32 207 -56 32 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -50 53 207 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 52 208 -50 53 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -31 23 207 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 23 208 -31 23 208 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -37 26 207 -36 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 25 208 -37 26 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -36 24 207 -35 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 24 208 -36 24 208 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -35 25 207 -35 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 25 208 -35 25 208 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -32 25 207 -31 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 24 208 -32 25 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -30 24 207 -30 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 24 208 -30 24 208 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 39 186 -57 48 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 50 186 -57 59 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 41 186 -54 46 199 -50 minecraft:stone
execute if score #zs room matches 4 run fill 32 186 -41 36 199 -34 minecraft:stone
execute if score #zs room matches 4 run fill 32 186 -32 36 199 -21 minecraft:stone
execute if score #zs room matches 5 run fill 40 186 -56 47 186 -54 minecraft:dirt
execute if score #zs room matches 6 run fill 40 187 -56 47 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 40 189 -56 47 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 51 186 -56 58 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 51 187 -56 58 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 51 189 -56 58 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 42 186 -53 45 186 -51 minecraft:dirt
execute if score #zs room matches 8 run fill 42 187 -53 45 188 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 42 189 -53 45 201 -51 minecraft:air
execute if score #zs room matches 8 run fill 33 186 -40 35 186 -35 minecraft:dirt
execute if score #zs room matches 8 run fill 33 187 -40 35 188 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 33 189 -40 35 201 -35 minecraft:air
execute if score #zs room matches 9 run fill 33 186 -31 35 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill 33 187 -31 35 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 33 189 -31 35 201 -22 minecraft:air
execute if score #zs room matches 9 positioned 26 201 -26 run function rlk:room/prop/i_house_b
execute if score #zs room matches 9 positioned 35 201 -32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 44 201 -48 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 23 201 -44 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned 25 202 -57 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 41 201 -53 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 30 202 -38 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 21 201 -40 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 33 202 -43 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 55 202 -48 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 47 201 -50 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 37 201 -54 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 47 201 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 37 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 32 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 48 201 -47 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 27 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 25 202 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 39 201 -41 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 54 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 36 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 47 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 27 203 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 37 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 42 201 -53 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 22 202 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 32 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 42 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 38 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 24 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 54 201 -46 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 27 202 -56 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 54 202 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 38 204 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 36 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 44 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 45 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 30 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 50 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 30 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 48 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock 23 209 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 209 -35 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 209 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 32 208 -56 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 33 208 -56 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 52 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 209 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 53 209 -50 minecraft:short_grass keep
return 10
