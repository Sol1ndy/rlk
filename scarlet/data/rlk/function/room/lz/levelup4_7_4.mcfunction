# 구역 건설 (levelup4_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 19 215 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 215 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 214 -59 18 214 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -40 19 215 -21 minecraft:stone
execute if score #zs room matches 6 run fill 1 201 -40 18 215 -22 minecraft:air
execute if score #zs room matches 7 run fill 1 214 -40 18 214 -22 minecraft:light[level=15]
execute if score #zs room matches 8 run fill 16 205 -31 17 205 -28 minecraft:gravel
execute if score #zs room matches 8 run fill 6 205 -44 9 205 -43 minecraft:coarse_dirt
execute if score #zs room matches 8 run fill 13 205 -41 14 205 -40 minecraft:packed_mud
execute if score #zs room matches 8 run fill 7 205 -57 10 205 -54 minecraft:gravel
execute if score #zs room matches 8 run fill 10 205 -56 11 205 -55 minecraft:packed_mud
execute if score #zs room matches 8 run fill 0 209 -50 0 212 -50 minecraft:moss_block
execute if score #zs room matches 8 run fill 0 202 -58 0 203 -58 minecraft:moss_block
execute if score #zs room matches 8 run fill 0 208 -51 0 211 -47 minecraft:andesite
execute if score #zs room matches 8 run fill 0 203 -60 0 204 -59 minecraft:tuff
execute if score #zs room matches 8 run fill 19 214 -60 19 215 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 214 -47 19 215 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 214 -58 19 215 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 7 204 -60 8 204 -60 minecraft:andesite
execute if score #zs room matches 8 run fill 11 206 -60 12 206 -60 minecraft:andesite
execute if score #zs room matches 8 run fill 15 211 -60 17 212 -60 minecraft:andesite
execute if score #zs room matches 8 run fill 2 201 -60 2 215 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 8 run fill 0 201 -39 0 215 -39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 8 run fill 0 215 -31 0 215 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 0 214 -28 0 215 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 215 -39 19 215 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 204 -33 19 206 -33 minecraft:andesite
execute if score #zs room matches 8 run fill 19 214 -37 19 215 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 215 -37 19 215 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 19 208 -35 19 208 -31 minecraft:moss_block
execute if score #zs room matches 8 run fill 12 215 -21 15 215 -21 minecraft:moss_block
execute if score #zs room matches 8 run fill 2 214 -21 7 215 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 11 201 -21 11 215 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 8 run fill 5 211 -21 9 212 -21 minecraft:moss_block
execute if score #zs room matches 8 run fill 1 201 -59 18 204 -57 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 -59 18 205 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 1 201 -56 3 204 -56 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 -56 3 205 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 5 201 -56 18 204 -56 minecraft:dirt
execute if score #zs room matches 8 run fill 5 205 -56 18 205 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 1 201 -55 2 204 -53 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 -55 2 205 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 6 201 -55 18 204 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 6 205 -55 18 205 -54 minecraft:podzol
execute if score #zs room matches 8 run fill 3 201 -54 3 204 -53 minecraft:dirt
execute if score #zs room matches 8 run fill 3 205 -54 3 205 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 5 201 -54 5 204 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 5 205 -54 5 205 -54 minecraft:podzol
execute if score #zs room matches 8 run fill 9 201 -53 18 204 -53 minecraft:dirt
execute if score #zs room matches 8 run fill 9 205 -53 18 205 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 1 201 -52 1 204 -52 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 -52 1 205 -52 minecraft:podzol
execute if score #zs room matches 8 run fill 11 201 -52 18 204 -52 minecraft:dirt
execute if score #zs room matches 8 run fill 11 205 -52 18 205 -52 minecraft:podzol
execute if score #zs room matches 8 run fill 12 201 -51 18 204 -50 minecraft:dirt
execute if score #zs room matches 8 run fill 12 205 -51 18 205 -50 minecraft:podzol
execute if score #zs room matches 8 run fill 13 201 -49 18 204 -37 minecraft:dirt
execute if score #zs room matches 8 run fill 13 205 -49 18 205 -37 minecraft:podzol
execute if score #zs room matches 8 run fill 6 201 -44 12 204 -36 minecraft:dirt
execute if score #zs room matches 8 run fill 6 205 -44 12 205 -36 minecraft:podzol
execute if score #zs room matches 8 run fill 3 201 -43 5 204 -22 minecraft:dirt
execute if score #zs room matches 8 run fill 3 205 -43 5 205 -22 minecraft:podzol
execute if score #zs room matches 8 run fill 1 201 -42 1 204 -22 minecraft:dirt
execute if score #zs room matches 8 run fill 1 205 -42 1 205 -22 minecraft:podzol
execute if score #zs room matches 8 run fill 2 201 -41 2 204 -22 minecraft:dirt
execute if score #zs room matches 8 run fill 2 205 -41 2 205 -22 minecraft:podzol
execute if score #zs room matches 8 run fill 13 201 -36 14 204 -36 minecraft:dirt
execute if score #zs room matches 8 run fill 13 205 -36 14 205 -36 minecraft:podzol
execute if score #zs room matches 8 run fill 16 201 -36 18 204 -28 minecraft:dirt
execute if score #zs room matches 9 run fill 16 205 -36 18 205 -28 minecraft:podzol
execute if score #zs room matches 10 run fill 6 201 -35 6 204 -22 minecraft:dirt
execute if score #zs room matches 11 run fill 6 205 -35 6 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 7 201 -32 7 204 -22 minecraft:dirt
execute if score #zs room matches 13 run fill 7 205 -32 7 205 -22 minecraft:podzol
execute if score #zs room matches 14 run fill 15 201 -32 15 204 -30 minecraft:dirt
execute if score #zs room matches 15 run fill 15 205 -32 15 205 -30 minecraft:podzol
execute if score #zs room matches 16 run fill 8 201 -31 8 204 -30 minecraft:dirt
execute if score #zs room matches 17 run fill 8 205 -31 8 205 -30 minecraft:podzol
execute if score #zs room matches 18 run fill 14 201 -31 14 204 -30 minecraft:dirt
execute if score #zs room matches 19 run fill 14 205 -31 14 205 -30 minecraft:podzol
execute if score #zs room matches 20 run fill 9 201 -30 9 204 -30 minecraft:dirt
execute if score #zs room matches 21 run fill 9 205 -30 9 205 -30 minecraft:podzol
execute if score #zs room matches 22 run fill 13 201 -30 13 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 13 205 -30 13 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -28 10 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 8 205 -28 10 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 17 201 -27 18 204 -26 minecraft:dirt
execute if score #zs room matches 23 run fill 17 205 -27 18 205 -26 minecraft:podzol
execute if score #zs room matches 23 run fill 18 201 -25 18 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 18 205 -25 18 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 17 201 -22 17 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 17 205 -22 17 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 4 201 -53 8 205 -52 minecraft:dirt
execute if score #zs room matches 23 run fill 4 206 -53 8 206 -52 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -52 3 205 -50 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -52 3 206 -50 minecraft:podzol
execute if score #zs room matches 23 run fill 9 201 -52 10 205 -50 minecraft:dirt
execute if score #zs room matches 23 run fill 9 206 -52 10 206 -50 minecraft:podzol
execute if score #zs room matches 23 run fill 1 201 -51 1 205 -43 minecraft:dirt
execute if score #zs room matches 23 run fill 1 206 -51 1 206 -43 minecraft:podzol
execute if score #zs room matches 23 run fill 4 201 -51 4 205 -51 minecraft:dirt
execute if score #zs room matches 23 run fill 4 206 -51 4 206 -51 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -51 8 205 -51 minecraft:dirt
execute if score #zs room matches 23 run fill 8 206 -51 8 206 -51 minecraft:podzol
execute if score #zs room matches 23 run fill 11 201 -51 11 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 11 206 -51 11 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -49 2 205 -49 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -49 2 206 -49 minecraft:podzol
execute if score #zs room matches 23 run fill 10 201 -49 10 205 -49 minecraft:dirt
execute if score #zs room matches 23 run fill 10 206 -49 10 206 -49 minecraft:podzol
execute if score #zs room matches 23 run fill 12 201 -49 12 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 12 206 -49 12 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -45 2 205 -42 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -45 2 206 -42 minecraft:podzol
execute if score #zs room matches 23 run fill 6 201 -45 10 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 6 206 -45 10 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 3 201 -44 5 205 -44 minecraft:dirt
execute if score #zs room matches 23 run fill 3 206 -44 5 206 -44 minecraft:podzol
execute if score #zs room matches 23 run fill 15 201 -36 15 205 -33 minecraft:dirt
execute if score #zs room matches 23 run fill 15 206 -36 15 206 -33 minecraft:podzol
execute if score #zs room matches 23 run fill 7 201 -35 14 205 -35 minecraft:dirt
execute if score #zs room matches 23 run fill 7 206 -35 14 206 -35 minecraft:podzol
execute if score #zs room matches 23 run fill 7 201 -34 7 205 -33 minecraft:dirt
execute if score #zs room matches 23 run fill 7 206 -34 7 206 -33 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -33 8 205 -32 minecraft:dirt
execute if score #zs room matches 23 run fill 8 206 -33 8 206 -32 minecraft:podzol
execute if score #zs room matches 23 run fill 14 201 -33 14 205 -32 minecraft:dirt
execute if score #zs room matches 23 run fill 14 206 -33 14 206 -32 minecraft:podzol
execute if score #zs room matches 23 run fill 13 201 -32 13 205 -31 minecraft:dirt
execute if score #zs room matches 24 run fill 13 206 -32 13 206 -31 minecraft:podzol
execute if score #zs room matches 24 run fill 9 201 -31 12 205 -31 minecraft:dirt
execute if score #zs room matches 24 run fill 9 206 -31 12 206 -31 minecraft:podzol
execute if score #zs room matches 24 run fill 10 201 -30 12 205 -29 minecraft:dirt
execute if score #zs room matches 24 run fill 10 206 -30 12 206 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -29 9 205 -29 minecraft:dirt
execute if score #zs room matches 24 run fill 8 206 -29 9 206 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 13 201 -29 13 205 -28 minecraft:dirt
execute if score #zs room matches 24 run fill 13 206 -29 13 206 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -28 12 205 -28 minecraft:dirt
execute if score #zs room matches 24 run fill 11 206 -28 12 206 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -27 11 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 11 206 -27 11 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -27 16 205 -27 minecraft:dirt
execute if score #zs room matches 24 run fill 14 206 -27 16 206 -27 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -26 16 205 -25 minecraft:dirt
execute if score #zs room matches 24 run fill 15 206 -26 16 206 -25 minecraft:podzol
execute if score #zs room matches 24 run fill 17 201 -25 17 205 -23 minecraft:dirt
execute if score #zs room matches 24 run fill 17 206 -25 17 206 -23 minecraft:podzol
execute if score #zs room matches 24 run fill 16 201 -24 16 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 16 206 -24 16 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -23 15 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 15 206 -23 15 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -51 7 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 5 207 -51 7 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -50 4 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 4 207 -50 4 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -50 8 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 8 207 -50 8 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 3 201 -49 3 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 3 207 -49 3 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 9 201 -49 9 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 9 207 -49 9 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 2 201 -48 2 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 2 207 -48 2 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 10 201 -48 10 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 10 207 -48 10 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -45 5 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 5 207 -45 5 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -34 14 206 -34 minecraft:dirt
execute if score #zs room matches 24 run fill 8 207 -34 14 207 -34 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -33 13 206 -33 minecraft:dirt
execute if score #zs room matches 24 run fill 11 207 -33 13 207 -33 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -32 12 206 -32 minecraft:dirt
execute if score #zs room matches 24 run fill 11 207 -32 12 207 -32 minecraft:podzol
execute if score #zs room matches 24 run fill 12 201 -27 13 206 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 12 207 -27 13 207 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -26 14 206 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 14 207 -26 14 207 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -24 15 206 -24 minecraft:dirt
execute if score #zs room matches 24 run fill 15 207 -24 15 207 -24 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -28 15 211 -28 minecraft:mossy_stone_bricks
execute if score #zs room matches 24 run fill 15 212 -28 15 212 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -29 15 211 -29 minecraft:stone_bricks
execute if score #zs room matches 24 run fill 14 212 -29 15 212 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -28 14 211 -28 minecraft:stone_bricks
execute if score #zs room matches 24 run fill 14 212 -28 14 212 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -56 4 212 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 24 run fill 4 213 -56 4 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 3 201 -55 3 212 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 24 run fill 3 213 -55 3 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -55 5 212 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 24 run fill 5 213 -55 5 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 9 201 -33 10 212 -32 minecraft:mossy_stone_bricks
execute if score #zs room matches 24 run fill 9 213 -33 10 213 -32 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -54 4 212 -54 minecraft:stone_bricks
execute if score #zs room matches 24 run fill 4 213 -54 4 213 -54 minecraft:podzol
execute if score #zs room matches 24 positioned 1 207 -49 run function rlk:room/prop/i_rock
execute if score #zs room matches 24 positioned 16 207 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 24 positioned 16 206 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 7 206 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 13 207 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 7 207 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 2 206 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 18 206 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 16 206 -40 run function rlk:room/prop/i_grass
execute if score #zs room matches 24 positioned 11 207 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 15 206 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 10 206 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 5 206 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 positioned 1 206 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 24 run setblock 9 214 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock 14 213 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock 9 214 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock 10 214 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock 3 214 -55 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock 10 214 -33 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock 4 214 -54 minecraft:short_grass keep
execute if score #zs room matches 25 positioned 4 206 -25 run function rlk:room/prop/i_shop
execute if score #zs room matches 25 positioned 4 206 -32 run function rlk:room/prop/i_sakura
execute if score #zs room matches 25 positioned 8 208 -50 run function rlk:room/prop/i_lantern
execute if score #zs room matches 25 positioned 9 208 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 25 positioned 7 206 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 25 positioned 10 208 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 25 positioned 11 207 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 25 positioned 6 206 -26 run function rlk:room/prop/i_petal
return 25
