# 구역 건설 (first1_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 214 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 214 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 214 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 213 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 214 -39 18 214 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 214 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 214 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 214 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 213 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 214 -20 18 214 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 10 205 -37 13 205 -34 minecraft:gravel
execute if score #zs room matches 3 run fill 15 205 -9 17 205 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 2 205 -33 3 205 -31 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 205 -39 2 205 -38 minecraft:moss_block
execute if score #zs room matches 3 run fill 3 205 -38 5 205 -36 minecraft:packed_mud
execute if score #zs room matches 3 run fill 0 214 -26 0 215 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 -30 0 215 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 0 215 -36 0 215 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 213 -32 0 215 -32 minecraft:andesite
execute if score #zs room matches 3 run fill 0 205 -30 0 207 -28 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 -29 0 210 -25 minecraft:calcite
execute if score #zs room matches 3 run fill 19 214 -36 19 214 -32 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 207 -36 19 209 -32 minecraft:tuff
execute if score #zs room matches 3 run fill 19 214 -37 19 215 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -34 19 201 -32 minecraft:tuff
execute if score #zs room matches 3 run fill 15 211 -40 16 213 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -40 0 215 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 7 215 -40 11 215 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 208 -5 0 209 -2 minecraft:calcite
execute if score #zs room matches 3 run fill 0 215 -3 0 215 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 -8 0 205 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 0 214 -15 0 215 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 212 -5 0 212 -3 minecraft:tuff
execute if score #zs room matches 3 run fill 19 214 -1 19 215 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -5 19 215 -5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 19 207 -13 19 210 -8 minecraft:andesite
execute if score #zs room matches 3 run fill 11 214 -1 12 215 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 215 -1 2 215 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 7 215 -1 10 215 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 215 -40 0 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 215 -40 19 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 215 -40 18 215 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 215 -39 18 215 -21 minecraft:air
execute if score #zs room matches 3 run fill 0 215 -20 0 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 215 -20 19 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 215 -1 18 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 215 -20 18 215 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 201 -39 15 204 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 1 205 -39 15 205 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -32 10 204 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 1 205 -32 10 205 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -30 11 204 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 11 205 -30 11 205 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -29 13 204 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 12 205 -29 13 205 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -28 18 204 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 16 205 -28 18 205 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -27 12 204 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 12 205 -27 12 205 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -26 15 204 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 15 205 -26 15 205 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -25 14 204 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 13 205 -25 14 205 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -19 10 204 -17 minecraft:dirt
execute if score #zs room matches 6 run fill 3 205 -19 10 205 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -16 10 204 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 6 205 -16 10 205 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -11 14 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 14 205 -11 14 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -10 11 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 11 205 -10 11 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -10 13 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 13 205 -10 13 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -9 10 204 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 10 205 -9 10 205 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -9 12 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 12 205 -9 12 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -8 2 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 1 205 -8 2 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -8 9 204 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -8 9 205 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -7 8 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 3 205 -7 8 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -4 10 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -4 10 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -2 9 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -2 9 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -39 16 205 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 16 206 -39 16 206 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -32 15 205 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 11 206 -32 15 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -31 12 205 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 11 206 -31 12 206 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -30 14 205 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 12 206 -30 14 206 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -30 18 205 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 18 206 -30 18 206 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -29 17 205 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 14 206 -29 17 206 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -19 2 205 -9 minecraft:dirt
execute if score #zs room matches 6 run fill 1 206 -19 2 206 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -16 5 205 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 3 206 -16 5 206 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -15 11 205 -14 minecraft:dirt
execute if score #zs room matches 7 run fill 6 206 -15 11 206 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -13 11 205 -12 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -13 11 206 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -11 10 205 -10 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -11 10 206 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -10 3 205 -8 minecraft:dirt
execute if score #zs room matches 7 run fill 3 206 -10 3 206 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -9 9 205 -9 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -9 9 206 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -39 18 206 -38 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -39 18 207 -38 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -37 17 206 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -37 17 207 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 16 201 -32 16 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 16 207 -32 16 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 18 201 -32 18 206 -31 minecraft:dirt
execute if score #zs room matches 7 run fill 18 207 -32 18 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -31 15 206 -31 minecraft:dirt
execute if score #zs room matches 7 run fill 13 207 -31 15 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -31 17 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -31 17 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -30 15 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 15 207 -30 15 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -13 3 206 -11 minecraft:dirt
execute if score #zs room matches 7 run fill 3 207 -13 3 207 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 18 201 -37 18 207 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 18 208 -37 18 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -32 17 207 -32 minecraft:dirt
execute if score #zs room matches 7 run fill 17 208 -32 17 208 -32 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -12 5 207 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 4 208 -12 5 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -8 8 207 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 6 208 -8 8 208 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -13 8 207 -13 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 4 208 -13 8 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -12 8 207 -9 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 6 208 -12 8 208 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -10 5 207 -8 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 4 208 -10 5 208 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 -2 14 210 -2 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 10 211 -2 14 211 -2 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -28 15 211 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 15 212 -28 15 212 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 14 201 -28 14 211 -26 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 14 212 -28 14 212 -26 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -27 13 211 -26 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 13 212 -27 13 212 -26 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 -12 12 211 -10 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 12 212 -12 12 212 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -11 11 211 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 11 212 -11 11 212 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -11 13 211 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 13 212 -11 13 212 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -6 10 211 -5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 9 212 -6 10 212 -5 minecraft:podzol
execute if score #zs room matches 7 positioned 3 207 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 13 206 -5 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 7 positioned 18 206 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 3 207 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 9 206 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 7 206 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 8 206 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 7 209 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 2 206 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 5 206 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 6 207 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 9 206 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 15 206 -20 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 6 207 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 13 206 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 17 206 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 16 207 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock 9 213 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 10 213 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 11 213 -11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 213 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 213 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 213 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 212 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 14 213 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 14 212 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 15 213 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 4 209 -9 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock 4 209 -8 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 5 209 -13 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 5 209 -8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 6 209 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 6 209 -8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 7 209 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 7 209 -8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 8 209 -13 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 8 209 -12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 8 209 -11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 8 209 -10 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 8 209 -9 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 8 209 -8 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 8 positioned 10 206 -34 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 8 positioned 4 209 -10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 14 206 -14 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned 18 208 -32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned 6 206 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 8 206 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 15 206 -15 run function rlk:room/prop/i_grass
return 8
