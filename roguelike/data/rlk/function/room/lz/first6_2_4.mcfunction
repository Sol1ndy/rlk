# 구역 건설 (first6_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 22 200 3 24 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill 39 200 -13 40 200 -12 minecraft:packed_mud
execute if score #zs room matches 4 run fill 48 200 -9 50 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill 20 201 -18 20 202 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 203 -8 20 203 -6 minecraft:calcite
execute if score #zs room matches 4 run fill 20 205 -5 20 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 20 202 -11 20 203 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -8 20 210 -8 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 210 -17 20 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 207 -20 36 208 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 23 206 -20 28 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 26 210 -20 30 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 3 20 204 8 minecraft:andesite
execute if score #zs room matches 4 run fill 20 206 13 20 208 13 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 16 20 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 203 9 20 205 14 minecraft:calcite
execute if score #zs room matches 4 run fill 20 207 6 20 207 11 minecraft:calcite
execute if score #zs room matches 4 run fill 20 209 14 20 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 206 1 39 207 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 207 13 39 208 17 minecraft:calcite
execute if score #zs room matches 4 run fill 39 201 13 39 210 13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 27 209 19 27 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 19 20 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 25 205 19 26 208 19 minecraft:calcite
execute if score #zs room matches 4 run fill 23 201 19 23 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 38 209 19 38 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 -10 59 206 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 209 -9 59 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -6 59 210 -6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 59 208 -6 59 208 -4 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 -9 59 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -13 59 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 209 -20 57 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 55 201 -20 56 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 51 209 -20 56 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 47 206 -20 47 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 56 204 -20 58 204 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 55 203 -1 57 204 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 56 204 -1 59 204 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 41 205 -1 45 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 44 208 -1 48 210 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 210 -1 41 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 46 210 -1 46 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 53 201 -12 58 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -11 54 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -9 58 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -5 32 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -4 25 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -4 33 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -2 31 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -1 25 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 8 31 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 9 27 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 9 31 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 12 30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 13 30 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 17 26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -11 58 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 -11 58 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 9 30 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 9 30 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 10 30 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 10 30 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 16 25 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 16 25 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 16 24 201 16 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 24 202 16 24 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 16 26 201 16 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 26 202 16 26 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 12 26 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 24 203 12 26 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 12 23 202 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 21 203 12 23 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 14 26 202 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 24 203 14 26 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 10 29 207 11 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 28 208 10 29 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 39 186 -7 46 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill 33 186 -1 37 199 12 minecraft:stone
execute if score #zs room matches 4 run fill 20 186 2 24 199 6 minecraft:stone
execute if score #zs room matches 5 run fill 26 186 2 31 199 6 minecraft:stone
execute if score #zs room matches 6 run fill 36 186 2 39 199 6 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 14 37 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -6 45 186 -2 minecraft:dirt
execute if score #zs room matches 8 run fill 40 187 -6 45 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 189 -6 45 201 -2 minecraft:air
execute if score #zs room matches 8 run fill 34 186 0 36 186 11 minecraft:dirt
execute if score #zs room matches 8 run fill 34 187 0 36 188 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 34 189 0 36 201 11 minecraft:air
execute if score #zs room matches 9 run fill 21 186 3 23 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill 21 187 3 23 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 3 23 201 5 minecraft:air
execute if score #zs room matches 9 run fill 27 186 3 30 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill 27 187 3 30 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 27 189 3 30 201 5 minecraft:air
execute if score #zs room matches 9 run fill 37 186 3 38 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill 37 187 3 38 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 37 189 3 38 201 5 minecraft:air
execute if score #zs room matches 9 run fill 34 186 15 36 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 34 187 15 36 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 15 36 201 18 minecraft:air
execute if score #zs room matches 9 positioned 51 201 -6 run function rlk:room/prop/i_house_a
execute if score #zs room matches 9 positioned 51 201 -10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 46 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 35 201 -9 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 9 positioned 28 202 -1 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 33 201 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 50 201 -14 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 37 201 -3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 35 201 14 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 56 202 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 33 201 -1 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 30 202 -4 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 34 201 -3 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 43 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 22 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 47 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 51 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 33 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 26 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 30 203 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 41 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 34 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 33 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 23 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 37 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 30 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 21 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 41 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 35 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 33 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 37 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 23 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 40 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 28 202 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 44 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 23 202 -1 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 31 202 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 23 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 run setblock 28 209 11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 29 209 10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 29 209 11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 204 12 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock 21 204 15 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock 22 204 12 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 22 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 23 204 12 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 23 204 15 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock 24 204 12 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 25 204 12 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 26 204 12 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 9 run setblock 26 204 13 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock 26 204 14 minecraft:dark_oak_fence[north=true] keep
return 10
