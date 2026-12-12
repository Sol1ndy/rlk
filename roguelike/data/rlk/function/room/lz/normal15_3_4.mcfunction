# 구역 건설 (normal15_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부른다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 39 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 5 run fill -20 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -15 200 18 -14 200 20 minecraft:gravel
execute if score #zs room matches 5 run fill -7 200 2 -5 200 3 minecraft:packed_mud
execute if score #zs room matches 5 run fill -11 200 4 -9 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill -23 200 19 -21 200 22 minecraft:gravel
execute if score #zs room matches 5 run fill -40 210 5 -40 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 10 -40 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 0 -40 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -31 208 0 -29 209 0 minecraft:calcite
execute if score #zs room matches 5 run fill -30 210 0 -30 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 0 -38 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 209 0 -32 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 210 0 -31 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -40 208 20 -40 208 22 minecraft:calcite
execute if score #zs room matches 5 run fill -40 201 29 -40 201 34 minecraft:andesite
execute if score #zs room matches 5 run fill -40 201 31 -40 204 35 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 23 -40 203 27 minecraft:calcite
execute if score #zs room matches 5 run fill -30 209 39 -26 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 203 39 -33 205 39 minecraft:andesite
execute if score #zs room matches 5 run fill -39 202 39 -37 204 39 minecraft:andesite
execute if score #zs room matches 5 run fill -39 210 39 -35 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill -1 202 4 -1 204 5 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 0 -1 201 4 minecraft:andesite
execute if score #zs room matches 5 run fill -1 205 15 -1 206 16 minecraft:andesite
execute if score #zs room matches 5 run fill -15 206 0 -13 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill -16 202 0 -13 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill -1 208 0 -1 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -15 209 0 -12 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 23 -1 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 37 -1 209 38 minecraft:tuff
execute if score #zs room matches 5 run fill -1 203 24 -1 206 28 minecraft:andesite
execute if score #zs room matches 5 run fill -19 201 39 -16 201 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -14 206 39 -11 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 39 -7 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -16 208 39 -15 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 39 -18 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 19 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 5 run fill -32 201 4 -32 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 6 -18 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 7 -16 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 9 -19 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 9 -16 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 10 -24 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 10 -18 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 11 -30 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 12 -35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 12 -28 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 13 -37 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 13 -34 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 13 -30 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 13 -27 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 13 -15 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 14 -36 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 14 -28 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 14 -23 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 14 -16 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 15 -38 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 15 -25 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 18 -25 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 19 -36 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 21 -34 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 22 -33 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 22 -14 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 23 -34 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 23 -32 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 23 -26 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 24 -31 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 24 -27 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 25 -28 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 25 -16 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 25 -14 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 26 -28 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 26 -18 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 26 -6 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 27 -19 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 27 -5 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 28 -14 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 29 -13 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 30 -6 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 34 -12 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 5 -33 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 5 -33 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 9 -17 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 9 -17 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 10 -19 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 10 -19 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 10 -17 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 10 -17 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 13 -31 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 13 -31 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 13 -18 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 13 -18 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 14 -34 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 14 -34 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 14 -29 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 14 -29 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 14 -19 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 14 -19 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 16 -36 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 16 -36 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 16 -28 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 16 -28 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 17 -27 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 17 -27 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 18 -26 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 18 -26 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 22 -31 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 22 -31 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 23 -31 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 23 -31 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 25 -31 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 25 -31 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 25 -15 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 25 -15 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 26 -16 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 26 -16 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 26 -14 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 26 -14 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 27 -15 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 27 -15 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 27 -7 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 27 -7 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 28 -13 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 28 -13 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 28 -7 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 28 -7 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 29 -12 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 29 -12 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 25 -33 201 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -33 202 25 -33 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 4 -33 201 4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -33 202 4 -33 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 6 -33 201 6 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -33 202 6 -33 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 5 -34 202 5 minecraft:dirt
execute if score #zs room matches 6 run fill -34 203 5 -34 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 11 -16 202 11 minecraft:dirt
execute if score #zs room matches 6 run fill -16 203 11 -16 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 26 -15 202 26 minecraft:dirt
execute if score #zs room matches 6 run fill -15 203 26 -15 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 28 -9 202 28 minecraft:dirt
execute if score #zs room matches 6 run fill -12 203 28 -9 203 28 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 29 -9 202 30 minecraft:dirt
execute if score #zs room matches 6 run fill -11 203 29 -9 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 6 -34 202 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -34 203 6 -34 203 6 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 26 -34 202 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -36 203 26 -34 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 26 -30 202 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -30 203 26 -30 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 31 -10 202 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -11 203 31 -10 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 31 -4 202 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -6 203 31 -4 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 32 -31 202 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -33 203 32 -31 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 4 -34 202 4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -34 203 4 -34 203 4 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 10 -16 202 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -16 203 10 -16 203 10 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 12 -16 202 12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -16 203 12 -16 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 26 -31 202 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -33 203 26 -31 203 31 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 30 -34 202 32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 203 30 -34 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 30 -30 202 32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -30 203 30 -30 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 31 -7 202 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -9 203 31 -7 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 34 -10 202 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -11 203 34 -10 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 34 -4 202 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -6 203 34 -4 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 6 -35 203 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -36 204 6 -35 204 7 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 8 -8 203 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -12 204 8 -8 204 9 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 10 -10 203 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -15 204 10 -10 204 11 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 4 -35 203 5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -39 204 4 -35 204 5 minecraft:podzol
execute if score #zs room matches 7 run fill -39 201 6 -37 203 7 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -39 204 6 -37 204 7 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 8 -13 203 9 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -15 204 8 -13 204 9 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 10 -8 203 12 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -9 204 10 -8 204 12 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 12 -10 203 12 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -15 204 12 -10 204 12 minecraft:podzol
execute if score #zs room matches 7 run fill -39 201 19 -39 205 22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -39 206 19 -39 206 22 minecraft:podzol
execute if score #zs room matches 7 run fill -8 201 15 -7 206 16 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -8 207 15 -7 207 16 minecraft:podzol
execute if score #zs room matches 7 run fill -26 201 32 -25 207 33 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -26 208 32 -25 208 33 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 38 -33 207 38 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -37 208 38 -33 208 38 minecraft:podzol
execute if score #zs room matches 7 run fill -29 186 0 -20 199 7 minecraft:stone
execute if score #zs room matches 8 run fill -12 186 20 -1 199 24 minecraft:stone
execute if score #zs room matches 9 run fill -28 186 1 -21 186 6 minecraft:dirt
execute if score #zs room matches 9 run fill -28 187 1 -21 188 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -28 189 1 -21 201 6 minecraft:air
execute if score #zs room matches 9 run fill -11 186 21 -2 186 23 minecraft:dirt
execute if score #zs room matches 9 run fill -11 187 21 -2 188 23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -11 189 21 -2 201 23 minecraft:air
execute if score #zs room matches 10 positioned -5 201 13 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 10 positioned -18 201 33 run function rlk:room/prop/i_house_c
execute if score #zs room matches 10 positioned -20 203 12 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -25 201 26 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -27 201 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -31 203 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -24 201 29 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -36 202 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -8 201 36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -34 202 11 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned -26 203 19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -7 201 20 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -37 201 25 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned -9 204 31 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -29 201 34 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -25 202 15 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -17 202 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -18 201 5 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -34 203 17 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -33 204 29 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned -13 203 28 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -22 201 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -11 205 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -30 203 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -32 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -39 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -5 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -27 203 17 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -22 203 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -18 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 205 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -24 202 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -13 201 24 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -32 203 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -25 202 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -22 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -25 201 27 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -25 202 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -17 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -24 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -27 202 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -33 204 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -6 204 32 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -23 201 19 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -32 202 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -25 202 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -29 203 19 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -10 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -35 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -15 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -8 205 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock -39 207 19 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 21 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 207 22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -37 209 38 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -35 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -25 209 32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -25 209 33 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -7 208 15 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -7 208 16 minecraft:cherry_leaves[persistent=true] keep
return 10
