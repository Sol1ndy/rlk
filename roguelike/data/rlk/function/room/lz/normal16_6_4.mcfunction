# 구역 건설 (normal16_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -16 200 -29 -14 200 -26 minecraft:packed_mud
execute if score #zs room matches 5 run fill -9 200 -28 -7 200 -25 minecraft:packed_mud
execute if score #zs room matches 5 run fill 6 200 -39 9 200 -36 minecraft:gravel
execute if score #zs room matches 5 run fill 11 200 -19 13 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 200 -31 -10 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 -52 -16 200 -49 minecraft:gravel
execute if score #zs room matches 5 run fill -20 208 -56 -20 208 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 -42 -20 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -50 -20 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -56 -1 209 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -1 203 -60 -1 205 -59 minecraft:tuff
execute if score #zs room matches 5 run fill -1 208 -51 -1 210 -50 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -54 -1 210 -54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -4 204 -60 -1 207 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 203 -60 -12 204 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -11 209 -60 -7 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 205 -26 -20 206 -22 minecraft:andesite
execute if score #zs room matches 5 run fill -20 201 -22 -20 210 -22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -20 202 -29 -20 205 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -5 203 -21 -4 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -4 209 -21 -2 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 207 -21 -4 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -10 207 -21 -6 208 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -21 -12 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -12 209 -21 -10 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -26 19 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -24 19 202 -24 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 208 -40 10 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 206 -40 14 206 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 209 -40 4 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 14 205 -40 19 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 209 -40 13 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 10 208 -40 13 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 -8 0 210 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -13 0 203 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 -8 0 208 -3 minecraft:andesite
execute if score #zs room matches 6 run fill 0 210 -11 0 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 19 210 -19 19 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 19 207 -16 19 207 -16 minecraft:moss_block
execute if score #zs room matches 6 run fill 19 204 -19 19 206 -15 minecraft:cobblestone
execute if score #zs room matches 6 run fill 19 209 -15 19 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 10 207 -1 15 209 -1 minecraft:andesite
execute if score #zs room matches 6 run fill 10 202 -1 15 203 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 1 203 -1 5 205 -1 minecraft:moss_block
execute if score #zs room matches 6 run fill 8 209 -1 11 210 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 2 209 -1 7 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 14 201 -1 19 201 -1 minecraft:tuff
execute if score #zs room matches 6 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -45 -7 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -44 -11 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -44 -6 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -43 -12 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -43 -6 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -42 -16 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -42 -12 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -42 -5 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -41 -18 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -41 -12 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -40 -11 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -40 -7 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -39 -19 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -39 -8 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -38 -18 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -38 -12 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -38 -9 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -36 -16 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -36 -13 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -33 4 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -32 3 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -32 6 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -31 2 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -31 7 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -30 3 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -30 5 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -30 8 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -28 9 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -22 2 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -21 2 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -17 10 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -16 12 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -15 13 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 8 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 8 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -8 8 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -7 8 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -4 16 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -2 15 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -44 -8 201 -40 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -44 -8 202 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -43 -11 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -43 -11 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -43 -7 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -43 -7 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -42 -15 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -42 -15 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -41 -16 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -41 -16 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -41 -13 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -41 -13 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -39 -18 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -39 -18 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -39 -12 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -39 -12 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -39 4 205 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 3 206 -39 4 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -38 2 205 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 2 206 -38 2 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -51 -2 205 -46 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -4 206 -51 -2 206 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -39 2 205 -39 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 2 206 -39 2 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -38 4 205 -37 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 206 -38 4 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -4 5 206 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 5 207 -4 5 207 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -32 4 206 -30 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 4 207 -32 4 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -31 3 206 -31 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 3 207 -31 3 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 -31 5 206 -31 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 5 207 -31 5 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -4 8 206 -2 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 6 207 -4 8 207 -2 minecraft:podzol
execute if score #zs room matches 7 run fill -14 201 -50 -13 207 -50 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -14 208 -50 -13 208 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -49 -13 207 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -13 208 -49 -13 208 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -51 -13 207 -51 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -13 208 -51 -13 208 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -50 -12 207 -50 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -12 208 -50 -12 208 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 -45 -14 207 -44 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -15 208 -45 -14 208 -44 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 -6 6 207 -5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 5 208 -6 6 208 -5 minecraft:podzol
execute if score #zs room matches 7 positioned 12 201 -35 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 7 positioned 14 201 -20 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -2 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -14 201 -57 run function rlk:room/prop/i_shop
execute if score #zs room matches 7 positioned 14 201 -17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 8 201 -21 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 12 202 -12 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -14 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 11 201 -31 run function rlk:room/prop/i_house_c
execute if score #zs room matches 7 positioned 1 202 -24 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 3 202 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -13 201 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 6 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 0 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -2 201 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -9 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 11 202 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -8 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -17 202 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 10 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -6 202 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -6 202 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -11 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -10 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -2 201 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -17 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 12 202 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -19 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 6 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 17 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 18 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 3 202 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -14 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 6 202 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 15 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -4 201 -53 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 10 202 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -12 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -10 201 -52 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 16 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -18 202 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -17 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -14 202 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -17 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock -15 209 -45 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -15 209 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -14 209 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -13 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -12 209 -50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -51 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -4 207 -47 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -46 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -3 207 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -49 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -3 207 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -2 207 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 -37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 3 207 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 3 207 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 3 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 207 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 208 -32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 4 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 208 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 209 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 5 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 209 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 7 208 -4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 7 208 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 208 -2 minecraft:cherry_leaves[persistent=true] keep
return 8
