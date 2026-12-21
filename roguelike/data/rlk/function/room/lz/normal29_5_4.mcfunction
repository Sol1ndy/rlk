# 구역 건설 (normal29_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 9 200 -45 12 200 -43 minecraft:gravel
execute if score #zs room matches 4 run fill 13 200 -52 17 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 200 -32 -8 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -5 200 -29 -2 200 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 -56 -7 200 -54 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 204 -55 -20 207 -55 minecraft:calcite
execute if score #zs room matches 4 run fill -20 203 -49 -20 203 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 -45 -20 207 -42 minecraft:andesite
execute if score #zs room matches 4 run fill -3 209 -60 -1 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 210 -60 -3 210 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -18 209 -60 -13 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 203 -29 -20 204 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -33 -20 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -35 -20 207 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 204 -38 -1 207 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 -33 -1 210 -31 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 -33 -1 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 210 -29 -1 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 -27 -1 208 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 209 -21 -11 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -16 209 -21 -11 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 210 -21 -13 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -56 19 210 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -59 19 206 -59 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -60 19 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 209 -48 19 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -45 19 210 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 -50 19 206 -47 minecraft:calcite
execute if score #zs room matches 4 run fill 14 201 -60 14 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 6 207 -60 7 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 14 203 -60 19 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 204 -41 8 205 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 203 -41 7 205 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -41 14 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 8 201 -41 8 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 13 209 -41 18 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 210 -41 17 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 3 201 -59 9 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -57 6 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -57 9 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -55 2 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -55 8 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -54 8 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -53 -2 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -53 1 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -52 -5 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -52 -1 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -52 8 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -51 7 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -49 1 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -48 2 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -47 6 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -46 0 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -45 -6 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -45 -1 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -44 -6 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -44 -2 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -26 -12 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -25 -17 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -25 -11 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -24 -18 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -54 7 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -54 7 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -53 2 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -53 2 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -53 8 201 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -53 8 202 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -51 -2 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -51 -2 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -51 6 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -51 6 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -50 -1 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -1 202 -50 -1 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -49 0 201 -47 minecraft:dirt
execute if score #zs room matches 4 run fill 0 202 -49 0 202 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -24 -12 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -24 -12 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -43 2 205 -43 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 2 206 -43 2 206 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -42 5 205 -42 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 206 -42 5 206 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -43 5 205 -43 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 206 -43 5 206 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -42 2 205 -42 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 2 206 -42 2 206 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -59 -3 206 -58 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -6 207 -59 -3 207 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -56 8 207 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 7 208 -56 8 208 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -24 -19 207 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -19 208 -24 -19 208 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -57 8 207 -57 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 7 208 -57 8 208 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -26 -19 207 -25 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -19 208 -26 -19 208 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 11 186 -60 19 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 9 186 -50 17 199 -43 minecraft:stone
execute if score #zs room matches 5 run fill -9 186 -32 -1 199 -26 minecraft:stone
execute if score #zs room matches 6 run fill 12 186 -59 18 186 -54 minecraft:dirt
execute if score #zs room matches 7 run fill 12 187 -59 18 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 -59 18 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 10 186 -49 16 186 -44 minecraft:dirt
execute if score #zs room matches 8 run fill 10 187 -49 16 188 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 10 189 -49 16 201 -44 minecraft:air
execute if score #zs room matches 9 run fill -8 186 -31 -2 186 -27 minecraft:dirt
execute if score #zs room matches 9 run fill -8 187 -31 -2 188 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 -31 -2 201 -27 minecraft:air
execute if score #zs room matches 9 positioned -16 201 -36 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 9 positioned -15 201 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 3 203 -49 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -6 201 -38 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 9 positioned -3 203 -50 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -15 201 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -16 201 -59 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -9 201 -44 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -15 201 -57 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -2 202 -52 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -8 201 -41 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -5 201 -42 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -9 201 -34 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 0 202 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -17 201 -44 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -12 201 -55 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -15 203 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -5 202 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -11 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 17 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -11 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -7 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -6 202 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -10 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -7 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 10 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 8 202 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 2 203 -49 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -10 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -12 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -9 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 6 201 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -2 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -12 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 13 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -14 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -1 201 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 17 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -3 202 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -13 203 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -18 201 -58 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 run setblock -19 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -6 208 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -5 208 -58 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -4 208 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -4 208 -58 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -3 208 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 2 207 -43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 207 -42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 207 -43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 207 -42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 -57 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 8 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned 4 203 -52 run function rlk:room/prop/i_sakura
return 10
