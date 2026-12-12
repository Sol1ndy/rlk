# 구역 건설 (normal10_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -3 200 12 -2 200 15 minecraft:packed_mud
execute if score #zs room matches 4 run fill -19 200 6 -18 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 200 1 -2 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -45 200 15 -42 200 16 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 200 1 -7 200 2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -28 200 2 -26 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 200 5 -56 200 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 200 3 -29 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill -60 205 10 -60 208 13 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 5 -60 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 6 -60 208 11 minecraft:calcite
execute if score #zs room matches 4 run fill -60 201 13 -60 204 18 minecraft:andesite
execute if score #zs room matches 4 run fill -44 209 0 -42 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 209 0 -57 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 210 0 -44 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -54 209 0 -51 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 210 19 -43 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 201 19 -52 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -53 208 19 -52 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 201 0 -28 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -28 209 0 -23 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 201 0 -32 202 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 205 0 -28 207 0 minecraft:tuff
execute if score #zs room matches 4 run fill -32 208 19 -30 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill -22 203 19 -22 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill -25 210 19 -23 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -32 203 19 -28 204 19 minecraft:andesite
execute if score #zs room matches 4 run fill -31 209 19 -27 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill -1 201 8 -1 210 8 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 202 13 -1 202 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 204 6 -1 204 9 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 8 -1 210 13 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 8 -1 210 13 minecraft:andesite
execute if score #zs room matches 5 run fill -5 206 0 -3 206 0 minecraft:calcite
execute if score #zs room matches 5 run fill -7 206 0 -6 209 0 minecraft:tuff
execute if score #zs room matches 5 run fill -18 209 0 -13 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -15 206 0 -13 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill -8 205 19 -8 205 19 minecraft:tuff
execute if score #zs room matches 5 run fill -13 209 19 -11 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 209 19 -8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 201 19 -6 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -40 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 5 run fill -49 201 1 -48 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 1 -36 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 2 -35 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 5 -46 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 6 -45 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 7 -44 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 8 -43 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 8 -37 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 9 -38 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 10 -50 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 12 -52 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 12 -16 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 13 -17 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 14 -46 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 14 -18 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 14 -8 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 15 -12 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 16 -47 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 16 -19 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 16 -7 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 17 -47 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 17 -9 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 18 -53 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 18 -48 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 18 -12 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 1 -44 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 1 -44 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 1 -37 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 1 -37 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 2 -43 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 2 -43 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 2 -36 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 2 -36 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 3 -47 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 3 -47 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 3 -44 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 3 -44 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -37 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 7 -37 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 8 -38 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 8 -38 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 12 -50 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 12 -50 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 15 -47 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 15 -47 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 17 -48 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 17 -48 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 18 -52 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 18 -52 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 18 -49 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 18 -49 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 2 -38 202 6 minecraft:dirt
execute if score #zs room matches 5 run fill -42 203 2 -38 203 6 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 14 -48 202 14 minecraft:dirt
execute if score #zs room matches 5 run fill -49 203 14 -48 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 15 -10 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill -10 203 15 -10 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 14 -47 202 14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -47 203 14 -47 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 15 -11 202 15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 203 15 -11 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 15 -9 202 15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -9 203 15 -9 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 7 -49 203 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -49 204 7 -49 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 7 -45 203 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -45 204 7 -45 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 10 -46 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -48 204 10 -46 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 11 -10 203 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -15 204 11 -10 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 7 -46 203 9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -48 204 7 -46 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 8 -49 203 13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -49 204 8 -49 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 8 -45 203 13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -45 204 8 -45 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 11 -9 203 14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -9 204 11 -9 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 12 -10 203 14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -15 204 12 -10 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 12 -36 205 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -36 206 12 -36 206 13 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 12 -37 205 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -37 206 12 -37 206 13 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 18 -14 206 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -15 207 18 -14 207 18 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 18 -16 206 18 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -16 207 18 -16 207 18 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 3 -46 207 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -46 208 3 -46 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 4 -54 207 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -54 208 4 -54 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 6 -36 207 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 8 -12 207 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -12 208 8 -12 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 1 -40 207 1 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -43 208 1 -40 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 3 -55 207 5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -55 208 3 -55 208 5 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 3 -45 207 4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -45 208 3 -45 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 4 -56 207 4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -56 208 4 -56 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 5 -36 207 5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 6 -37 207 6 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 7 -12 207 7 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -13 208 7 -12 208 7 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 8 -13 207 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -13 208 8 -13 208 8 minecraft:podzol
execute if score #zs room matches 6 positioned -54 201 11 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 6 positioned -23 201 5 run function rlk:room/prop/i_hall
execute if score #zs room matches 6 positioned -21 201 11 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -57 201 7 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -33 201 15 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned -40 204 4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -30 201 4 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned -21 201 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -22 201 14 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned -36 202 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -40 201 14 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -4 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -18 201 10 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned -18 202 15 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -44 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -36 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -30 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -4 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -32 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -19 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -2 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -26 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -34 201 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -27 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -30 201 5 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -13 205 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -14 202 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -2 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -32 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -28 201 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -15 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -48 203 17 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -53 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -33 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -37 203 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -56 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -50 202 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -59 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -11 205 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -48 202 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -26 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock -56 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -55 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -55 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -55 209 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -54 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -46 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -45 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -43 209 1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -42 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -41 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -40 209 1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -37 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 208 18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -49 205 7 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 6 run setblock -49 205 8 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -49 205 9 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -49 205 10 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -49 205 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -49 205 12 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 6 run setblock -48 205 7 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -47 205 7 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -46 205 7 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -46 205 13 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock -45 205 7 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock -45 205 8 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -45 205 9 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -45 205 10 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -45 205 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -45 205 12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -45 205 13 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 6 run setblock -15 205 11 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 6 run setblock -15 205 12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -15 205 13 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -15 205 14 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock -14 205 11 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -14 205 14 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -13 205 11 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -13 205 14 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -12 205 11 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -12 205 14 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -11 205 11 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -10 205 11 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -9 205 11 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock -9 205 12 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -9 205 13 minecraft:dark_oak_fence[north=true] keep
return 7
