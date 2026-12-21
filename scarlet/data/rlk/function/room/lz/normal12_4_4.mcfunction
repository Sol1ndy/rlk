# 구역 건설 (normal12_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -48 200 10 -46 200 12 minecraft:packed_mud
execute if score #zs room matches 4 run fill -57 200 -15 -54 200 -13 minecraft:packed_mud
execute if score #zs room matches 4 run fill -31 200 5 -30 200 8 minecraft:gravel
execute if score #zs room matches 4 run fill -35 200 9 -33 200 10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -48 200 -7 -45 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill -59 200 -6 -58 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 208 -16 -60 210 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 205 -17 -60 206 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -60 201 -17 -60 201 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -7 -60 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 204 -12 -60 206 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -13 -60 201 -8 minecraft:andesite
execute if score #zs room matches 4 run fill -41 210 -12 -41 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 209 -9 -41 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 201 -20 -41 202 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 208 -20 -54 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -54 201 -20 -49 202 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -53 209 -20 -49 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -20 -60 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -57 208 -20 -54 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 13 -60 210 13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 201 1 -60 210 1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 208 7 -60 208 10 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 5 -60 210 5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 202 8 -60 205 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 209 19 -46 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 209 19 -50 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill -58 207 19 -54 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 14 -21 201 15 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 13 -21 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 15 -21 210 17 minecraft:tuff
execute if score #zs room matches 4 run fill -21 204 10 -21 207 14 minecraft:calcite
execute if score #zs room matches 4 run fill -21 203 0 -21 203 3 minecraft:tuff
execute if score #zs room matches 4 run fill -21 209 3 -21 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 210 0 -31 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -36 205 0 -32 206 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 209 0 -25 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 201 0 -30 201 0 minecraft:andesite
execute if score #zs room matches 4 run fill -36 208 19 -36 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 210 19 -25 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 209 19 -22 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 209 19 -33 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -59 201 -11 -49 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -1 -52 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 0 -52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -51 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 5 -53 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 7 -22 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 8 -56 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 8 -22 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 9 -57 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 10 -55 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 10 -28 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 11 -57 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 11 -23 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 12 -55 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 13 -56 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 14 -57 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 0 -53 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 0 -53 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 1 -53 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 1 -53 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 5 -55 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 5 -55 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 6 -56 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 6 -56 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 12 -56 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 12 -56 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 13 -57 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 13 -57 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 14 -58 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 14 -58 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 16 -59 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 16 -59 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 1 -55 202 1 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 1 -55 203 1 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 2 -58 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 2 -58 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 2 -55 202 4 minecraft:dirt
execute if score #zs room matches 5 run fill -55 203 2 -55 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 4 -56 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -57 203 4 -56 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 11 -59 207 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -59 208 11 -59 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 2 -56 207 3 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -57 208 2 -56 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 8 -28 207 9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -29 208 8 -28 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 9 -30 207 10 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 10 -29 207 10 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -29 208 10 -29 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 12 -59 207 15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 208 12 -59 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -18 -55 199 -13 minecraft:stone
execute if score #zs room matches 5 run fill -53 186 -18 -41 199 -13 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -8 -55 199 -3 minecraft:stone
execute if score #zs room matches 7 run fill -53 186 -8 -41 199 -3 minecraft:stone
execute if score #zs room matches 8 run fill -59 186 -17 -56 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -59 187 -17 -56 188 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -59 189 -17 -56 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -52 186 -17 -42 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -52 187 -17 -42 188 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -52 189 -17 -42 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -59 186 -7 -56 186 -4 minecraft:dirt
execute if score #zs room matches 8 run fill -59 187 -7 -56 188 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -59 189 -7 -56 201 -4 minecraft:air
execute if score #zs room matches 9 run fill -52 186 -7 -42 186 -4 minecraft:dirt
execute if score #zs room matches 9 run fill -52 187 -7 -42 188 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -52 189 -7 -42 201 -4 minecraft:air
execute if score #zs room matches 9 positioned -44 201 14 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 9 positioned -45 201 3 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -40 201 5 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -27 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -57 202 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -38 201 8 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 9 positioned -57 202 9 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -59 201 -3 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -32 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -49 201 5 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -45 201 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -42 201 -11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -35 201 7 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 9 positioned -47 201 1 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -48 201 3 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -40 201 1 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned -35 201 10 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -54 201 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -43 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -51 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -59 203 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -44 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -36 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -58 203 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -50 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -38 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -55 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -40 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -48 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -52 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -48 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -29 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -41 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -47 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -55 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -31 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -45 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -47 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 202 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -42 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -45 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 run setblock -59 209 11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 209 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 209 14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -57 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -57 209 3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -56 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -29 209 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -28 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -28 209 9 minecraft:cherry_leaves[persistent=true] keep
return 10
