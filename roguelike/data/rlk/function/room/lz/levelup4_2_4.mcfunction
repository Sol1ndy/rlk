# 구역 건설 (levelup4_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 0 38 208 18 minecraft:air
execute if score #zs room matches 4 run fill 20 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 27 200 12 31 200 14 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 13 23 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 200 21 5 200 22 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 200 7 18 200 9 minecraft:gravel
execute if score #zs room matches 5 run fill 19 200 7 22 200 8 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 3 0 201 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 207 0 0 209 2 minecraft:andesite
execute if score #zs room matches 5 run fill 0 201 12 0 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 203 13 0 204 13 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 1 0 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 6 0 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 0 5 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 18 201 0 18 203 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 201 0 6 202 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 210 0 5 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 4 208 0 7 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 8 210 0 11 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 26 0 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 32 0 210 32 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 210 21 0 210 22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 31 19 204 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 201 27 19 201 32 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 24 19 202 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 209 39 10 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 210 39 16 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 210 39 8 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 209 39 15 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 -10 20 208 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 20 206 -11 20 209 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 -9 20 203 -4 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 -20 20 209 -16 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -13 20 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 -7 39 210 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 -6 39 210 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 202 -5 39 205 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 26 209 -20 31 210 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 21 205 -20 21 206 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 -20 20 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 27 210 -20 27 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 5 39 207 6 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 0 39 210 3 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 7 39 201 12 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 203 19 34 205 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 210 19 27 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 210 19 30 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 201 19 33 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 23 203 19 28 205 19 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 18 minecraft:air
execute if score #zs room matches 5 run fill 34 201 -17 34 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -16 33 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -16 37 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -15 32 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -15 38 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -14 31 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -14 38 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -13 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -13 38 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -10 37 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -9 36 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -8 35 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -5 34 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -4 25 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -4 33 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -3 26 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -3 32 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -2 31 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 3 1 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 3 8 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 4 8 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 5 7 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 5 9 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 6 5 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 9 31 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 11 1 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 12 4 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 29 8 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 30 2 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 30 9 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 32 1 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 32 9 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 33 2 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 33 8 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -15 35 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -15 35 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -14 32 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -14 32 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -14 36 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -14 36 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -13 31 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -13 31 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -13 37 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -13 37 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -12 31 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -12 31 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -11 31 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -11 31 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -11 34 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -11 34 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 27 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -10 27 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -10 33 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -10 33 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -8 34 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -8 34 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -6 32 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -6 32 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -5 31 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -5 31 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -4 30 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -4 30 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 3 6 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 3 6 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 4 1 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 4 1 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 4 7 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 7 202 4 7 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 8 4 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 8 4 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 10 3 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 10 3 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 7 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 30 7 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 32 2 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 32 2 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 32 8 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 32 8 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 33 3 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 33 3 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -11 30 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -11 30 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -10 28 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -10 28 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -10 31 202 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 31 203 -10 31 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -9 32 202 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 32 203 -9 32 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 5 4 202 5 minecraft:dirt
execute if score #zs room matches 6 run fill 2 203 5 4 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 6 2 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 2 203 6 2 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 8 3 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 8 3 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 2 12 205 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 206 2 12 206 3 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 1 12 205 1 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 9 206 1 12 206 1 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 2 11 205 3 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 9 206 2 11 206 3 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -11 36 207 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 35 208 -11 36 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -10 35 207 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 34 208 -10 35 208 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 30 12 207 30 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 208 30 12 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -12 28 207 -11 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 -12 28 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -10 36 207 -10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 208 -10 36 208 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 6 4 207 7 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 208 6 4 208 7 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 29 11 207 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 11 208 29 11 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 30 10 207 30 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 10 208 30 10 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 19 186 2 24 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 2 31 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 2 39 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 19 186 11 24 199 15 minecraft:stone
execute if score #zs room matches 8 run fill 26 186 11 39 199 15 minecraft:stone
execute if score #zs room matches 9 run fill 20 186 3 23 186 6 minecraft:dirt
execute if score #zs room matches 9 run fill 20 187 3 23 188 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 20 189 3 23 201 6 minecraft:air
execute if score #zs room matches 9 run fill 27 186 3 30 186 6 minecraft:dirt
execute if score #zs room matches 9 run fill 27 187 3 30 188 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 27 189 3 30 201 6 minecraft:air
execute if score #zs room matches 9 run fill 34 186 3 38 186 6 minecraft:dirt
execute if score #zs room matches 9 run fill 34 187 3 38 188 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 3 38 201 6 minecraft:air
execute if score #zs room matches 9 run fill 20 186 12 23 186 14 minecraft:dirt
execute if score #zs room matches 9 run fill 20 187 12 23 188 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 20 189 12 23 201 14 minecraft:air
execute if score #zs room matches 9 run fill 27 186 12 38 186 14 minecraft:dirt
execute if score #zs room matches 10 run fill 27 187 12 38 188 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 27 189 12 38 201 14 minecraft:air
execute if score #zs room matches 10 positioned 6 201 24 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 10 positioned 16 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 33 201 7 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned 26 201 13 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned 27 203 -5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 26 202 9 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned 5 201 15 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 13 201 21 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 3 202 35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 6 201 17 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 10 positioned 35 201 -3 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 10 201 24 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned 23 201 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 29 201 2 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned 6 201 1 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 35 201 15 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 1 202 31 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 24 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 27 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 2 201 36 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 22 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 7 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 11 201 19 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 15 201 20 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 32 202 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 20 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 24 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 8 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 38 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 17 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 34 201 -1 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 32 201 -1 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 30 204 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 31 201 5 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 16 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 3 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 16 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 25 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 33 203 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 37 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 25 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 18 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 202 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 13 201 24 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 25 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 29 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 38 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 38 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 37 201 -1 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 12 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock 3 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 9 207 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 10 207 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 10 207 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 10 207 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 10 209 30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 12 207 3 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 12 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 27 209 -12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 28 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 34 209 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 35 209 -11 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 35 209 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 36 209 -11 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 36 209 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 17 201 9 run function rlk:room/prop/i_sakura_big
return 11
