# 구역 건설 (normal7_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -60 214 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 40 -41 214 40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 59 -41 214 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 41 -41 213 58 minecraft:air
execute if score #zs room matches 2 run fill -59 214 41 -41 214 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 214 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 214 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 20 -22 214 20 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 21 -22 213 39 minecraft:air
execute if score #zs room matches 3 run fill -39 214 21 -22 214 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 40 -21 214 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 59 -22 214 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 40 -22 213 58 minecraft:air
execute if score #zs room matches 4 run fill -40 214 40 -22 214 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -57 205 56 -53 205 58 minecraft:moss_block
execute if score #zs room matches 5 run fill -42 205 50 -38 205 53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -59 205 42 -58 205 44 minecraft:gravel
execute if score #zs room matches 5 run fill -50 205 50 -48 205 53 minecraft:packed_mud
execute if score #zs room matches 5 run fill -45 205 53 -41 205 54 minecraft:gravel
execute if score #zs room matches 5 run fill -45 205 48 -41 205 49 minecraft:gravel
execute if score #zs room matches 5 run fill -60 206 55 -60 207 56 minecraft:andesite
execute if score #zs room matches 5 run fill -60 214 42 -60 215 44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 214 54 -60 215 54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 45 -60 207 48 minecraft:cobblestone
execute if score #zs room matches 5 run fill -45 214 40 -42 215 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 211 40 -50 214 40 minecraft:tuff
execute if score #zs room matches 5 run fill -52 208 40 -49 209 40 minecraft:calcite
execute if score #zs room matches 5 run fill -57 215 40 -53 215 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 213 40 -46 215 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -51 211 40 -49 213 40 minecraft:tuff
execute if score #zs room matches 5 run fill -49 214 59 -46 215 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 213 59 -49 214 59 minecraft:andesite
execute if score #zs room matches 5 run fill -55 215 59 -51 215 59 minecraft:calcite
execute if score #zs room matches 5 run fill -50 215 59 -46 215 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 59 -57 208 59 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 59 -54 215 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 201 20 -40 215 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 202 20 -40 205 21 minecraft:tuff
execute if score #zs room matches 5 run fill -40 204 23 -40 207 28 minecraft:calcite
execute if score #zs room matches 5 run fill -21 214 23 -21 215 24 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 215 37 -21 215 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 214 21 -21 215 21 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 29 -21 210 31 minecraft:calcite
execute if score #zs room matches 5 run fill -21 203 29 -21 206 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 209 31 -21 211 31 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 214 20 -39 215 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 214 20 -23 214 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 215 20 -37 215 20 minecraft:andesite
execute if score #zs room matches 5 run fill -37 215 20 -34 215 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 201 20 -23 202 20 minecraft:andesite
execute if score #zs room matches 5 run fill -34 212 20 -32 214 20 minecraft:andesite
execute if score #zs room matches 5 run fill -21 210 46 -21 210 50 minecraft:calcite
execute if score #zs room matches 5 run fill -21 214 42 -21 215 46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 214 45 -21 215 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 215 53 -21 215 57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 44 -21 210 47 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 201 59 -37 215 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -30 208 59 -25 208 59 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 59 -26 215 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 215 40 -60 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 40 -41 215 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 59 -41 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 41 -41 215 58 minecraft:air
execute if score #zs room matches 5 run fill -40 215 20 -40 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 215 20 -21 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 215 20 -22 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 215 21 -22 215 39 minecraft:air
execute if score #zs room matches 5 run fill -21 215 40 -21 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 215 59 -22 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 215 40 -22 215 58 minecraft:air
execute if score #zs room matches 5 run fill -39 201 21 -22 204 22 minecraft:dirt
execute if score #zs room matches 5 run fill -39 205 21 -22 205 22 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 23 -22 204 27 minecraft:dirt
execute if score #zs room matches 5 run fill -38 205 23 -22 205 27 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 27 -39 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -39 205 27 -39 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 28 -38 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -38 205 28 -38 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 28 -22 204 29 minecraft:dirt
execute if score #zs room matches 5 run fill -35 205 28 -22 205 29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 30 -33 204 30 minecraft:dirt
execute if score #zs room matches 5 run fill -37 205 30 -33 205 30 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 30 -22 204 36 minecraft:dirt
execute if score #zs room matches 5 run fill -28 205 30 -22 205 36 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 31 -35 204 31 minecraft:dirt
execute if score #zs room matches 5 run fill -37 205 31 -35 205 31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 32 -36 204 33 minecraft:dirt
execute if score #zs room matches 5 run fill -37 205 32 -36 205 33 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 34 -37 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -37 205 34 -37 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 39 -36 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -36 205 39 -36 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 40 -40 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -40 205 40 -40 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 41 -52 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -59 205 41 -52 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 41 -35 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -35 205 41 -35 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 44 -31 204 57 minecraft:dirt
execute if score #zs room matches 5 run fill -34 205 44 -31 205 57 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 46 -51 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -51 205 46 -51 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 46 -41 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -41 205 46 -41 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 46 -26 204 57 minecraft:dirt
execute if score #zs room matches 5 run fill -30 205 46 -26 205 57 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 47 -50 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -50 205 47 -50 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 47 -42 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -42 205 47 -42 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 47 -23 204 58 minecraft:dirt
execute if score #zs room matches 5 run fill -25 205 47 -23 205 58 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 48 -43 204 58 minecraft:dirt
execute if score #zs room matches 6 run fill -49 205 48 -43 205 58 minecraft:podzol
execute if score #zs room matches 7 run fill -22 201 49 -22 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill -22 205 49 -22 205 58 minecraft:podzol
execute if score #zs room matches 8 run fill -34 201 58 -32 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill -34 205 58 -32 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill -28 201 58 -26 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill -28 205 58 -26 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill -32 201 30 -29 205 31 minecraft:dirt
execute if score #zs room matches 9 run fill -32 206 30 -29 206 31 minecraft:podzol
execute if score #zs room matches 9 run fill -34 201 31 -33 205 31 minecraft:dirt
execute if score #zs room matches 9 run fill -34 206 31 -33 206 31 minecraft:podzol
execute if score #zs room matches 9 run fill -35 201 32 -34 205 34 minecraft:dirt
execute if score #zs room matches 9 run fill -35 206 32 -34 206 34 minecraft:podzol
execute if score #zs room matches 9 run fill -29 201 32 -29 205 36 minecraft:dirt
execute if score #zs room matches 9 run fill -29 206 32 -29 206 36 minecraft:podzol
execute if score #zs room matches 9 run fill -36 201 34 -36 205 38 minecraft:dirt
execute if score #zs room matches 9 run fill -36 206 34 -36 206 38 minecraft:podzol
execute if score #zs room matches 9 run fill -35 201 35 -35 205 40 minecraft:dirt
execute if score #zs room matches 9 run fill -35 206 35 -35 206 40 minecraft:podzol
execute if score #zs room matches 9 run fill -28 201 37 -22 205 37 minecraft:dirt
execute if score #zs room matches 9 run fill -28 206 37 -22 206 37 minecraft:podzol
execute if score #zs room matches 9 run fill -34 201 38 -34 205 39 minecraft:dirt
execute if score #zs room matches 9 run fill -34 206 38 -34 206 39 minecraft:podzol
execute if score #zs room matches 9 run fill -26 201 38 -25 205 38 minecraft:dirt
execute if score #zs room matches 9 run fill -26 206 38 -25 206 38 minecraft:podzol
execute if score #zs room matches 9 run fill -26 201 39 -26 205 39 minecraft:dirt
execute if score #zs room matches 9 run fill -26 206 39 -26 206 39 minecraft:podzol
execute if score #zs room matches 9 run fill -27 201 40 -27 205 45 minecraft:dirt
execute if score #zs room matches 9 run fill -27 206 40 -27 206 45 minecraft:podzol
execute if score #zs room matches 9 run fill -51 201 41 -51 205 45 minecraft:dirt
execute if score #zs room matches 9 run fill -51 206 41 -51 206 45 minecraft:podzol
execute if score #zs room matches 9 run fill -41 201 41 -41 205 45 minecraft:dirt
execute if score #zs room matches 9 run fill -41 206 41 -41 206 45 minecraft:podzol
execute if score #zs room matches 9 run fill -50 201 45 -50 205 46 minecraft:dirt
execute if score #zs room matches 9 run fill -50 206 45 -50 206 46 minecraft:podzol
execute if score #zs room matches 9 run fill -42 201 45 -42 205 46 minecraft:dirt
execute if score #zs room matches 9 run fill -42 206 45 -42 206 46 minecraft:podzol
execute if score #zs room matches 9 run fill -30 201 45 -28 205 45 minecraft:dirt
execute if score #zs room matches 9 run fill -30 206 45 -28 206 45 minecraft:podzol
execute if score #zs room matches 9 run fill -26 201 45 -26 205 45 minecraft:dirt
execute if score #zs room matches 9 run fill -26 206 45 -26 206 45 minecraft:podzol
execute if score #zs room matches 9 run fill -49 201 46 -49 205 47 minecraft:dirt
execute if score #zs room matches 9 run fill -49 206 46 -49 206 47 minecraft:podzol
execute if score #zs room matches 9 run fill -43 201 46 -43 205 47 minecraft:dirt
execute if score #zs room matches 9 run fill -43 206 46 -43 206 47 minecraft:podzol
execute if score #zs room matches 9 run fill -25 201 46 -23 205 46 minecraft:dirt
execute if score #zs room matches 9 run fill -25 206 46 -23 206 46 minecraft:podzol
execute if score #zs room matches 9 run fill -48 201 47 -46 205 47 minecraft:dirt
execute if score #zs room matches 9 run fill -48 206 47 -46 206 47 minecraft:podzol
execute if score #zs room matches 9 run fill -22 201 47 -22 205 48 minecraft:dirt
execute if score #zs room matches 9 run fill -22 206 47 -22 206 48 minecraft:podzol
execute if score #zs room matches 9 run fill -31 201 32 -30 206 39 minecraft:dirt
execute if score #zs room matches 9 run fill -31 207 32 -30 207 39 minecraft:podzol
execute if score #zs room matches 9 run fill -33 201 34 -32 206 39 minecraft:dirt
execute if score #zs room matches 9 run fill -33 207 34 -32 207 39 minecraft:podzol
execute if score #zs room matches 9 run fill -34 201 35 -34 206 37 minecraft:dirt
execute if score #zs room matches 9 run fill -34 207 35 -34 207 37 minecraft:podzol
execute if score #zs room matches 9 run fill -29 201 37 -29 206 39 minecraft:dirt
execute if score #zs room matches 9 run fill -29 207 37 -29 207 39 minecraft:podzol
execute if score #zs room matches 9 run fill -28 201 38 -27 206 39 minecraft:dirt
execute if score #zs room matches 9 run fill -28 207 38 -27 207 39 minecraft:podzol
execute if score #zs room matches 9 run fill -24 201 38 -22 206 45 minecraft:dirt
execute if score #zs room matches 9 run fill -24 207 38 -22 207 45 minecraft:podzol
execute if score #zs room matches 9 run fill -25 201 39 -25 206 45 minecraft:dirt
execute if score #zs room matches 9 run fill -25 207 39 -25 207 45 minecraft:podzol
execute if score #zs room matches 9 run fill -26 201 40 -26 206 44 minecraft:dirt
execute if score #zs room matches 9 run fill -26 207 40 -26 207 44 minecraft:podzol
execute if score #zs room matches 9 run fill -50 201 41 -49 206 41 minecraft:dirt
execute if score #zs room matches 9 run fill -50 207 41 -49 207 41 minecraft:podzol
execute if score #zs room matches 9 run fill -43 201 41 -42 206 41 minecraft:dirt
execute if score #zs room matches 10 run fill -43 207 41 -42 207 41 minecraft:podzol
execute if score #zs room matches 10 run fill -50 201 42 -50 206 44 minecraft:dirt
execute if score #zs room matches 10 run fill -50 207 42 -50 207 44 minecraft:podzol
execute if score #zs room matches 10 run fill -42 201 42 -42 206 44 minecraft:dirt
execute if score #zs room matches 10 run fill -42 207 42 -42 207 44 minecraft:podzol
execute if score #zs room matches 10 run fill -49 201 43 -49 206 45 minecraft:dirt
execute if score #zs room matches 10 run fill -49 207 43 -49 207 45 minecraft:podzol
execute if score #zs room matches 10 run fill -43 201 43 -43 206 45 minecraft:dirt
execute if score #zs room matches 10 run fill -43 207 43 -43 207 45 minecraft:podzol
execute if score #zs room matches 10 run fill -29 201 44 -28 206 44 minecraft:dirt
execute if score #zs room matches 10 run fill -29 207 44 -28 207 44 minecraft:podzol
execute if score #zs room matches 10 run fill -48 201 45 -47 206 46 minecraft:dirt
execute if score #zs room matches 10 run fill -48 207 45 -47 207 46 minecraft:podzol
execute if score #zs room matches 10 run fill -45 201 45 -44 206 45 minecraft:dirt
execute if score #zs room matches 10 run fill -45 207 45 -44 207 45 minecraft:podzol
execute if score #zs room matches 10 run fill -46 201 46 -46 206 46 minecraft:dirt
execute if score #zs room matches 10 run fill -46 207 46 -46 207 46 minecraft:podzol
execute if score #zs room matches 10 run fill -22 201 46 -22 206 46 minecraft:dirt
execute if score #zs room matches 10 run fill -22 207 46 -22 207 46 minecraft:podzol
execute if score #zs room matches 10 run fill -30 201 44 -30 206 44 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -30 207 44 -30 207 44 minecraft:podzol
execute if score #zs room matches 10 run fill -48 201 41 -44 207 44 minecraft:dirt
execute if score #zs room matches 10 run fill -48 208 41 -44 208 44 minecraft:podzol
execute if score #zs room matches 10 run fill -49 201 42 -49 207 42 minecraft:dirt
execute if score #zs room matches 10 run fill -49 208 42 -49 208 42 minecraft:podzol
execute if score #zs room matches 10 run fill -43 201 42 -43 207 42 minecraft:dirt
execute if score #zs room matches 10 run fill -43 208 42 -43 208 42 minecraft:podzol
execute if score #zs room matches 10 run fill -46 201 45 -46 207 45 minecraft:dirt
execute if score #zs room matches 10 run fill -46 208 45 -46 208 45 minecraft:podzol
execute if score #zs room matches 10 run fill -33 201 40 -31 207 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -33 208 40 -31 208 43 minecraft:podzol
execute if score #zs room matches 10 run fill -34 201 42 -34 207 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -34 208 42 -34 208 43 minecraft:podzol
execute if score #zs room matches 10 run fill -30 201 42 -28 207 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -30 208 42 -28 208 43 minecraft:podzol
execute if score #zs room matches 10 run fill -34 201 40 -34 207 41 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -34 208 40 -34 208 41 minecraft:podzol
execute if score #zs room matches 10 run fill -30 201 40 -28 207 41 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -30 208 40 -28 208 41 minecraft:podzol
execute if score #zs room matches 10 run fill -39 201 26 -39 211 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -39 212 26 -39 212 26 minecraft:podzol
execute if score #zs room matches 10 run fill -39 201 23 -39 211 25 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -39 212 23 -39 212 25 minecraft:podzol
execute if score #zs room matches 10 run fill -31 201 58 -29 211 58 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -31 212 58 -29 212 58 minecraft:podzol
execute if score #zs room matches 10 run fill -36 201 28 -36 212 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -36 213 28 -36 213 29 minecraft:podzol
execute if score #zs room matches 10 run fill -33 201 32 -32 212 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 10 run fill -33 213 32 -32 213 33 minecraft:podzol
execute if score #zs room matches 10 run fill -37 201 28 -37 212 29 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -37 213 28 -37 213 29 minecraft:podzol
execute if score #zs room matches 10 run fill -45 201 46 -44 212 47 minecraft:stone_bricks
execute if score #zs room matches 10 run fill -45 213 46 -44 213 47 minecraft:podzol
execute if score #zs room matches 10 positioned -46 206 50 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -39 206 33 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -42 206 52 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -37 206 21 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -22 206 50 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -37 206 54 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -53 206 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -40 206 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -30 206 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -55 206 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -45 206 56 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -26 206 55 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 206 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -31 206 26 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -28 206 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -26 208 43 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -56 206 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -37 206 52 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -36 206 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -22 206 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -26 206 54 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -32 206 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 206 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 206 45 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -37 206 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -30 206 53 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -31 206 55 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -34 206 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock -45 214 47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -44 214 47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 213 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -37 214 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -36 214 28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 214 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 214 32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -31 213 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -34 209 40 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock -34 209 41 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -34 209 42 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -34 209 43 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 10 run setblock -33 209 43 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -32 209 43 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -31 209 43 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 10 run setblock -28 209 41 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 10 run setblock -28 209 42 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 11 positioned -55 206 48 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 11 positioned -52 206 55 run function rlk:room/prop/i_shop
execute if score #zs room matches 11 positioned -26 206 34 run function rlk:room/prop/i_house_b_r3
execute if score #zs room matches 11 positioned -49 208 44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -49 208 44 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -27 206 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -24 206 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -50 207 45 run function rlk:room/prop/i_petal
return 11
