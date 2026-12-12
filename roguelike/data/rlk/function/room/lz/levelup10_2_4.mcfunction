# 구역 건설 (levelup10_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -1 200 -28 2 200 -26 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 209 -23 -20 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -35 -20 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -32 -20 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -20 208 -32 -20 210 -31 minecraft:calcite
execute if score #zs room matches 4 run fill -19 205 -40 -14 205 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 210 -40 -16 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -11 207 -40 -7 209 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -8 207 -40 -6 209 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -19 205 -40 -14 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -14 209 -21 -12 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 201 -21 -3 204 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -17 210 -21 -12 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 -46 0 207 -45 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 -46 0 201 -43 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -59 0 210 -59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 0 208 -54 0 210 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 0 208 -42 0 208 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 19 206 -53 19 206 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -45 19 210 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -47 19 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 201 -60 6 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 14 209 -60 18 210 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 14 210 -60 15 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 204 -60 4 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 206 -60 15 209 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 15 209 -60 17 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -27 19 205 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -32 19 202 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -27 19 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 -33 19 202 -28 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -36 19 206 -32 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -26 19 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 5 210 -21 5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 201 -21 19 202 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 9 209 -21 9 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 1 201 -56 3 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -54 1 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -54 3 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -54 13 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -51 8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -51 12 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 8 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -50 10 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 6 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -49 9 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -48 5 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -48 7 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -47 12 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -35 18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -34 15 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -29 -11 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -28 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -28 -13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -27 -11 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -26 -15 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -26 16 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -23 -16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -23 18 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -22 -15 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -54 2 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -54 2 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -53 1 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -53 1 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -53 3 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -53 3 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -53 12 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -53 12 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -51 5 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -51 5 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -34 18 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -34 18 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -32 16 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -32 16 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -26 17 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -26 17 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -25 -12 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -25 -12 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -25 18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -25 18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 12 201 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 202 -54 12 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -32 18 202 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 17 203 -32 18 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -26 18 202 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 18 203 -26 18 203 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -55 11 202 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 4 203 -55 11 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -54 11 202 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 203 -54 11 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -54 5 202 -52 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 203 -54 5 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -52 11 202 -52 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 6 203 -52 11 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -37 14 205 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 13 206 -37 14 206 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -36 14 205 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 13 206 -36 14 206 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -48 11 207 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 11 208 -48 11 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -36 5 207 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -27 -13 207 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -13 208 -27 -13 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -59 10 207 -59 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 5 208 -59 10 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -49 12 207 -49 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 11 208 -49 12 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -48 12 207 -48 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 12 208 -48 12 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -38 5 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 5 208 -38 5 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -37 4 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 208 -37 4 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -37 6 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 6 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -27 -12 207 -26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -12 208 -27 -12 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -26 -13 207 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -14 208 -26 -13 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -9 186 -40 0 199 -31 minecraft:stone
execute if score #zs room matches 6 run fill -9 186 -32 -3 199 -28 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 -26 -3 199 -21 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 -39 -1 186 -32 minecraft:dirt
execute if score #zs room matches 7 run fill -8 187 -39 -1 188 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -8 189 -39 -1 201 -32 minecraft:air
execute if score #zs room matches 8 run fill -8 186 -31 -4 186 -29 minecraft:dirt
execute if score #zs room matches 8 run fill -8 187 -31 -4 188 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -8 189 -31 -4 201 -29 minecraft:air
execute if score #zs room matches 8 run fill -8 186 -25 -4 186 -22 minecraft:dirt
execute if score #zs room matches 8 run fill -8 187 -25 -4 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 -25 -4 201 -22 minecraft:air
execute if score #zs room matches 9 positioned -14 201 -36 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 9 positioned 6 201 -45 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 9 positioned 10 201 -39 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 14 201 -44 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 1 201 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 1 201 -22 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 3 201 -33 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 7 204 -55 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -1 201 -27 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -19 202 -22 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned 15 202 -29 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 1 201 -57 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 15 201 -48 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 8 201 -35 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned 18 204 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -16 202 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -5 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 15 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 14 201 -59 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -6 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 5 201 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 10 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 18 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -15 202 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 9 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 7 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 3 202 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 14 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 14 201 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 3 202 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 6 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 9 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 7 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 11 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 11 201 -35 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -11 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -10 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 8 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 18 204 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 8 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -14 209 -26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -14 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -13 209 -27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -13 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -13 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -12 209 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -12 209 -26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 209 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 5 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 209 -36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 6 209 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 6 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 10 209 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 11 209 -48 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 12 209 -49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 13 207 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 14 207 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 14 207 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 204 -55 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 9 run setblock 4 204 -54 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 run setblock 5 204 -55 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 6 204 -55 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock 6 204 -52 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 9 run setblock 8 204 -55 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock 8 204 -52 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock 9 204 -55 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 9 204 -52 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 10 204 -55 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 10 204 -52 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock 11 204 -55 minecraft:dark_oak_fence[west=true] keep
return 10
