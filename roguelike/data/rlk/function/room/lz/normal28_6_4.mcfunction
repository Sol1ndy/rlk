# 구역 건설 (normal28_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 214 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 214 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 214 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 21 -1 213 38 minecraft:air
execute if score #zs room matches 2 run fill -19 214 21 -1 214 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 20 19 214 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 214 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 213 39 minecraft:air
execute if score #zs room matches 3 run fill 0 214 21 18 214 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 40 0 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 40 19 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 59 18 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 40 18 213 58 minecraft:air
execute if score #zs room matches 4 run fill 1 214 40 18 214 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 13 205 56 15 205 58 minecraft:packed_mud
execute if score #zs room matches 5 run fill -16 205 35 -15 205 38 minecraft:gravel
execute if score #zs room matches 5 run fill 0 205 36 4 205 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 209 34 -20 210 36 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 206 26 -20 206 28 minecraft:tuff
execute if score #zs room matches 5 run fill -20 211 21 -20 211 24 minecraft:tuff
execute if score #zs room matches 5 run fill -20 212 28 -20 215 30 minecraft:calcite
execute if score #zs room matches 5 run fill -20 215 21 -20 215 22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 23 -20 209 27 minecraft:calcite
execute if score #zs room matches 5 run fill -8 215 20 -7 215 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 201 20 -14 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill -11 210 20 -9 211 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -6 211 20 -6 211 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 212 20 -4 215 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -3 210 20 -2 212 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -13 205 39 -12 208 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -2 215 39 -1 215 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 208 39 -13 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill -12 201 39 -12 215 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -16 207 39 -13 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -14 206 39 -9 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 19 215 33 19 215 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 215 26 19 215 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 208 28 19 208 31 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 215 34 19 215 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 215 29 19 215 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 215 23 19 215 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 17 205 20 17 208 20 minecraft:calcite
execute if score #zs room matches 5 run fill 18 204 20 18 207 20 minecraft:tuff
execute if score #zs room matches 5 run fill 0 212 20 5 212 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 214 20 4 215 20 minecraft:calcite
execute if score #zs room matches 5 run fill 4 215 20 5 215 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 8 214 20 12 215 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 41 0 207 41 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 215 45 0 215 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 213 40 0 215 45 minecraft:calcite
execute if score #zs room matches 5 run fill 0 207 55 0 207 56 minecraft:tuff
execute if score #zs room matches 5 run fill 19 207 43 19 210 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 43 19 204 48 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 214 49 19 215 51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 215 48 19 215 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 54 19 215 54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 19 215 40 19 215 44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 215 59 11 215 59 minecraft:tuff
execute if score #zs room matches 5 run fill 12 215 59 15 215 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 206 59 14 209 59 minecraft:tuff
execute if score #zs room matches 5 run fill 3 205 59 8 208 59 minecraft:calcite
execute if score #zs room matches 5 run fill 8 203 59 13 205 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 215 20 -20 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 20 -1 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 39 -1 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 21 -1 215 38 minecraft:air
execute if score #zs room matches 5 run fill 19 215 20 19 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 215 20 18 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 215 21 18 215 39 minecraft:air
execute if score #zs room matches 5 run fill 0 215 40 0 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 215 40 19 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 215 59 18 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 215 40 18 215 58 minecraft:air
execute if score #zs room matches 5 run fill -19 201 21 -12 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill -19 205 21 -12 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 21 18 204 33 minecraft:dirt
execute if score #zs room matches 7 run fill -2 205 21 18 205 33 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 26 -11 204 38 minecraft:dirt
execute if score #zs room matches 7 run fill -11 205 26 -11 205 38 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 26 -3 204 38 minecraft:dirt
execute if score #zs room matches 7 run fill -7 205 26 -3 205 38 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 27 -10 204 27 minecraft:dirt
execute if score #zs room matches 7 run fill -10 205 27 -10 205 27 minecraft:podzol
execute if score #zs room matches 7 run fill -8 201 28 -8 204 38 minecraft:dirt
execute if score #zs room matches 7 run fill -8 205 28 -8 205 38 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 30 -9 204 38 minecraft:dirt
execute if score #zs room matches 8 run fill -10 205 30 -9 205 38 minecraft:podzol
execute if score #zs room matches 8 run fill -2 201 34 4 204 38 minecraft:dirt
execute if score #zs room matches 8 run fill -2 205 34 4 205 38 minecraft:podzol
execute if score #zs room matches 8 run fill 6 201 34 14 204 34 minecraft:dirt
execute if score #zs room matches 8 run fill 6 205 34 14 205 34 minecraft:podzol
execute if score #zs room matches 8 run fill 16 201 34 18 204 35 minecraft:dirt
execute if score #zs room matches 8 run fill 16 205 34 18 205 35 minecraft:podzol
execute if score #zs room matches 8 run fill 17 201 36 18 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 17 205 36 18 205 58 minecraft:podzol
execute if score #zs room matches 8 run fill 5 201 38 5 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 5 205 38 5 205 58 minecraft:podzol
execute if score #zs room matches 8 run fill 0 201 39 4 204 39 minecraft:dirt
execute if score #zs room matches 8 run fill 0 205 39 4 205 39 minecraft:podzol
execute if score #zs room matches 8 run fill 1 201 40 4 204 52 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 40 4 205 52 minecraft:podzol
execute if score #zs room matches 8 run fill 6 201 40 7 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 6 205 40 7 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 8 201 41 8 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 8 205 41 8 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 16 201 41 16 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 16 205 41 16 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 9 201 42 9 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 9 205 42 9 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 15 201 42 15 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 15 205 42 15 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 10 201 43 14 204 49 minecraft:dirt
execute if score #zs room matches 9 run fill 10 205 43 14 205 49 minecraft:podzol
execute if score #zs room matches 9 run fill 10 201 50 11 204 50 minecraft:dirt
execute if score #zs room matches 9 run fill 10 205 50 11 205 50 minecraft:podzol
execute if score #zs room matches 9 run fill 13 201 50 14 204 50 minecraft:dirt
execute if score #zs room matches 9 run fill 13 205 50 14 205 50 minecraft:podzol
execute if score #zs room matches 9 run fill 10 201 51 10 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 10 205 51 10 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 14 201 51 14 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 14 205 51 14 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 11 201 52 11 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 11 205 52 11 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 13 201 52 13 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 13 205 52 13 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 2 201 53 4 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 2 205 53 4 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 12 201 53 12 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 12 205 53 12 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill -11 201 21 -11 205 25 minecraft:dirt
execute if score #zs room matches 9 run fill -11 206 21 -11 206 25 minecraft:podzol
execute if score #zs room matches 9 run fill -3 201 21 -3 205 25 minecraft:dirt
execute if score #zs room matches 9 run fill -3 206 21 -3 206 25 minecraft:podzol
execute if score #zs room matches 9 run fill -7 201 25 -4 205 25 minecraft:dirt
execute if score #zs room matches 9 run fill -7 206 25 -4 206 25 minecraft:podzol
execute if score #zs room matches 9 run fill -10 201 26 -10 205 26 minecraft:dirt
execute if score #zs room matches 9 run fill -10 206 26 -10 206 26 minecraft:podzol
execute if score #zs room matches 9 run fill -8 201 26 -8 205 27 minecraft:dirt
execute if score #zs room matches 9 run fill -8 206 26 -8 206 27 minecraft:podzol
execute if score #zs room matches 9 run fill -9 201 27 -9 205 27 minecraft:dirt
execute if score #zs room matches 9 run fill -9 206 27 -9 206 27 minecraft:podzol
execute if score #zs room matches 9 run fill 5 201 34 5 205 37 minecraft:dirt
execute if score #zs room matches 9 run fill 5 206 34 5 206 37 minecraft:podzol
execute if score #zs room matches 9 run fill 15 201 34 15 205 36 minecraft:dirt
execute if score #zs room matches 9 run fill 15 206 34 15 206 36 minecraft:podzol
execute if score #zs room matches 9 run fill 6 201 35 14 205 35 minecraft:dirt
execute if score #zs room matches 9 run fill 6 206 35 14 206 35 minecraft:podzol
execute if score #zs room matches 9 run fill 6 201 36 9 205 36 minecraft:dirt
execute if score #zs room matches 9 run fill 6 206 36 9 206 36 minecraft:podzol
execute if score #zs room matches 10 run fill 16 201 36 16 205 40 minecraft:dirt
execute if score #zs room matches 10 run fill 16 206 36 16 206 40 minecraft:podzol
execute if score #zs room matches 10 run fill 6 201 37 8 205 39 minecraft:dirt
execute if score #zs room matches 10 run fill 6 206 37 8 206 39 minecraft:podzol
execute if score #zs room matches 10 run fill 8 201 40 9 205 40 minecraft:dirt
execute if score #zs room matches 10 run fill 8 206 40 9 206 40 minecraft:podzol
execute if score #zs room matches 10 run fill 15 201 40 15 205 41 minecraft:dirt
execute if score #zs room matches 10 run fill 15 206 40 15 206 41 minecraft:podzol
execute if score #zs room matches 10 run fill 9 201 41 10 205 41 minecraft:dirt
execute if score #zs room matches 10 run fill 9 206 41 10 206 41 minecraft:podzol
execute if score #zs room matches 10 run fill 14 201 41 14 205 42 minecraft:dirt
execute if score #zs room matches 10 run fill 14 206 41 14 206 42 minecraft:podzol
execute if score #zs room matches 10 run fill 10 201 42 13 205 42 minecraft:dirt
execute if score #zs room matches 10 run fill 10 206 42 13 206 42 minecraft:podzol
execute if score #zs room matches 10 run fill 1 201 53 1 205 58 minecraft:dirt
execute if score #zs room matches 10 run fill 1 206 53 1 206 58 minecraft:podzol
execute if score #zs room matches 10 run fill -10 201 21 -9 206 21 minecraft:dirt
execute if score #zs room matches 10 run fill -10 207 21 -9 207 21 minecraft:podzol
execute if score #zs room matches 10 run fill -5 201 21 -4 206 21 minecraft:dirt
execute if score #zs room matches 10 run fill -5 207 21 -4 207 21 minecraft:podzol
execute if score #zs room matches 10 run fill -10 201 22 -10 206 25 minecraft:dirt
execute if score #zs room matches 10 run fill -10 207 22 -10 207 25 minecraft:podzol
execute if score #zs room matches 10 run fill -4 201 22 -4 206 24 minecraft:dirt
execute if score #zs room matches 10 run fill -4 207 22 -4 207 24 minecraft:podzol
execute if score #zs room matches 10 run fill -7 201 24 -5 206 24 minecraft:dirt
execute if score #zs room matches 10 run fill -7 207 24 -5 207 24 minecraft:podzol
execute if score #zs room matches 10 run fill -9 201 25 -8 206 25 minecraft:dirt
execute if score #zs room matches 10 run fill -9 207 25 -8 207 25 minecraft:podzol
execute if score #zs room matches 10 run fill -9 201 26 -9 206 26 minecraft:dirt
execute if score #zs room matches 10 run fill -9 207 26 -9 207 26 minecraft:podzol
execute if score #zs room matches 10 run fill 10 201 36 14 206 40 minecraft:dirt
execute if score #zs room matches 10 run fill 10 207 36 14 207 40 minecraft:podzol
execute if score #zs room matches 10 run fill 9 201 37 9 206 39 minecraft:dirt
execute if score #zs room matches 10 run fill 9 207 37 9 207 39 minecraft:podzol
execute if score #zs room matches 10 run fill 15 201 37 15 206 39 minecraft:dirt
execute if score #zs room matches 10 run fill 15 207 37 15 207 39 minecraft:podzol
execute if score #zs room matches 10 run fill 11 201 41 13 206 41 minecraft:dirt
execute if score #zs room matches 10 run fill 11 207 41 13 207 41 minecraft:podzol
execute if score #zs room matches 10 run fill -8 201 21 -6 207 23 minecraft:dirt
execute if score #zs room matches 10 run fill -8 208 21 -6 208 23 minecraft:podzol
execute if score #zs room matches 10 run fill -9 201 22 -9 207 24 minecraft:dirt
execute if score #zs room matches 10 run fill -9 208 22 -9 208 24 minecraft:podzol
execute if score #zs room matches 10 run fill -5 201 22 -5 207 23 minecraft:dirt
execute if score #zs room matches 10 run fill -5 208 22 -5 208 23 minecraft:podzol
execute if score #zs room matches 10 run fill -8 201 24 -8 207 24 minecraft:dirt
execute if score #zs room matches 10 run fill -8 208 24 -8 208 24 minecraft:podzol
execute if score #zs room matches 10 run fill -10 201 28 -9 210 29 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -10 211 28 -9 211 29 minecraft:podzol
execute if score #zs room matches 10 run fill 12 201 50 12 210 52 minecraft:stone_bricks
execute if score #zs room matches 10 run fill 12 211 50 12 211 52 minecraft:podzol
execute if score #zs room matches 10 run fill 11 201 51 11 210 51 minecraft:stone_bricks
execute if score #zs room matches 10 run fill 11 211 51 11 211 51 minecraft:podzol
execute if score #zs room matches 10 run fill 13 201 51 13 210 51 minecraft:stone_bricks
execute if score #zs room matches 10 run fill 13 211 51 13 211 51 minecraft:podzol
execute if score #zs room matches 10 positioned 16 206 51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -5 206 26 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -17 206 27 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 3 206 38 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned 9 206 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 11 206 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 7 206 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 206 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 1 206 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -17 206 33 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 5 206 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 7 206 49 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -17 206 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -8 209 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 1 206 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -14 206 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 7 206 51 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -11 206 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -15 206 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 206 41 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 17 206 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -13 206 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 13 208 40 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 10 206 58 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 9 206 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 5 206 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 6 206 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 10 206 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 16 206 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 3 206 39 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 2 206 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock -10 212 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 212 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 212 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 12 212 50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 12 212 52 minecraft:short_grass keep
execute if score #zs room matches 11 positioned 3 206 54 run function rlk:room/prop/i_house_a
execute if score #zs room matches 11 positioned -9 206 32 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned 1 206 27 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned -5 206 29 run function rlk:room/prop/i_shop
execute if score #zs room matches 11 positioned 3 206 44 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned 2 206 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 2 206 56 run function rlk:room/prop/i_petal
return 11
