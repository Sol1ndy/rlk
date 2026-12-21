# 구역 건설 (normal3_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 5 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 32 200 3 36 200 4 minecraft:packed_mud
execute if score #zs room matches 5 run fill 21 200 4 24 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill 53 200 27 54 200 29 minecraft:packed_mud
execute if score #zs room matches 5 run fill 32 200 5 33 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 200 5 23 200 8 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 206 8 20 207 11 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 17 20 210 17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 205 12 20 205 14 minecraft:calcite
execute if score #zs room matches 5 run fill 33 202 0 36 205 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 208 0 37 209 0 minecraft:calcite
execute if score #zs room matches 5 run fill 27 210 0 27 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 209 0 38 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill 37 203 0 39 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 205 24 20 208 29 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 204 24 20 205 29 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 24 20 209 24 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 31 20 210 31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 33 201 39 33 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 24 208 39 27 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill 23 206 39 28 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill 27 206 39 30 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill 35 210 39 36 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 11 59 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 12 59 208 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 1 59 210 5 minecraft:calcite
execute if score #zs room matches 5 run fill 59 202 4 59 204 8 minecraft:andesite
execute if score #zs room matches 5 run fill 51 210 0 54 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 205 0 49 206 0 minecraft:andesite
execute if score #zs room matches 5 run fill 47 208 0 51 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill 41 209 0 43 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 33 59 210 35 minecraft:tuff
execute if score #zs room matches 5 run fill 59 201 32 59 203 33 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 32 59 207 36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 32 59 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 209 39 47 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 40 205 39 45 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill 43 202 39 47 203 39 minecraft:calcite
execute if score #zs room matches 5 run fill 56 201 39 56 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 26 201 1 27 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 3 25 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 7 26 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 7 52 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 8 53 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 9 46 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 9 54 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 10 55 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 11 28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 11 45 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 12 26 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 12 30 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 12 45 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 13 30 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 14 31 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 14 46 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 14 54 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 15 37 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 16 25 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 16 48 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 16 53 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 17 21 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 17 52 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 19 22 201 20 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 19 30 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 19 45 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 20 23 201 20 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 20 25 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 20 47 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 21 24 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 21 48 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 22 47 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 22 49 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 23 34 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 24 35 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 24 50 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 26 40 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 27 33 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 27 40 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 28 26 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 28 41 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 29 42 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 29 47 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 30 27 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 33 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 30 38 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 31 32 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 31 37 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 31 45 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 1 25 201 2 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 1 25 202 2 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 8 51 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 8 51 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 9 48 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 9 48 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 9 53 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 9 53 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 10 45 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 10 45 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 10 47 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 10 47 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 10 53 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 10 53 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 11 46 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 11 46 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 11 54 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 11 54 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 12 28 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 12 28 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 13 29 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 13 29 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 30 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 14 30 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 14 36 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 14 36 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 15 27 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 15 27 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 15 52 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 15 52 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 16 26 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 16 26 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 16 51 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 16 51 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 17 25 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 17 25 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 17 29 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 17 29 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 18 23 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 18 23 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 18 28 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 18 28 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 19 25 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 19 25 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 20 24 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 20 24 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 22 46 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 22 46 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 23 47 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 23 47 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 25 45 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 25 45 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 26 36 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 26 36 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 26 44 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 26 44 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 27 34 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 27 34 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 27 37 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 27 37 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 28 33 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 28 33 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 28 44 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 28 44 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 30 32 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 30 32 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 30 36 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 30 36 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 10 43 201 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 43 202 10 43 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 14 37 201 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 37 202 14 37 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 14 35 201 14 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 35 202 14 35 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 9 44 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 44 203 9 44 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 10 52 202 14 minecraft:dirt
execute if score #zs room matches 6 run fill 48 203 10 52 203 14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 15 28 202 17 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 15 28 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 16 27 202 17 minecraft:dirt
execute if score #zs room matches 6 run fill 27 203 16 27 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 16 29 202 16 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 16 29 203 16 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 17 26 202 17 minecraft:dirt
execute if score #zs room matches 6 run fill 26 203 17 26 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 18 25 202 18 minecraft:dirt
execute if score #zs room matches 6 run fill 24 203 18 25 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 10 32 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 32 203 10 32 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 12 38 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 36 203 12 38 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 9 43 202 9 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 43 203 9 43 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 9 45 202 9 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 45 203 9 45 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 10 38 202 11 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 203 10 38 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 12 35 202 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 203 12 35 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 5 44 203 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 43 204 5 44 204 5 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 5 48 203 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 48 204 5 48 204 7 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 5 47 203 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 45 204 5 47 204 8 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 6 44 203 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 43 204 6 44 204 8 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 8 48 203 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 48 204 8 48 204 8 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 29 44 206 30 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 43 207 29 44 207 30 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 14 28 207 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 27 208 14 28 208 14 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 28 36 207 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 36 208 28 36 208 29 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 13 28 207 13 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 27 208 13 28 208 13 minecraft:podzol
execute if score #zs room matches 7 run fill 46 201 27 47 207 28 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 46 208 27 47 208 28 minecraft:podzol
execute if score #zs room matches 7 run fill 35 201 28 35 207 29 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 35 208 28 35 208 29 minecraft:podzol
execute if score #zs room matches 7 positioned 37 201 5 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 7 positioned 54 201 27 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 7 positioned 31 201 21 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 28 201 22 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 30 202 19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 50 204 11 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 45 201 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 30 201 33 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 50 201 20 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 30 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 52 201 4 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned 52 201 30 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 34 202 25 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 7 positioned 56 201 8 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned 44 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 53 201 20 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 56 201 5 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned 48 201 31 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 40 201 32 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 40 201 4 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 26 201 10 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 33 203 29 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 21 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 26 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 22 203 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 37 201 19 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 51 202 17 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 37 201 5 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 30 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 29 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 32 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 27 201 21 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 44 205 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 37 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 41 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 38 201 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 41 201 21 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 44 201 33 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 27 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 57 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 56 201 24 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 34 204 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 22 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 55 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 33 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 43 202 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 26 202 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 34 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 24 203 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 46 203 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 46 203 26 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 49 202 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 run setblock 27 209 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 209 14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 209 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 209 29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 209 28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 43 208 30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 44 208 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 46 209 27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 47 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 204 10 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 7 run setblock 32 204 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 32 204 12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 32 204 13 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 33 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 33 204 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 34 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 34 204 13 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 35 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 36 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 37 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 38 204 10 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 38 204 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 38 204 12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 38 204 13 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 7 run setblock 43 205 5 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 7 run setblock 43 205 6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 43 205 7 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 7 run setblock 44 205 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 45 205 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 46 205 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 46 205 8 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 47 205 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 47 205 8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 48 205 5 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 48 205 6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 48 205 7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 48 205 8 minecraft:dark_oak_fence[west=true,north=true] keep
return 8
