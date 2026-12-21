# 구역 건설 (first2_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -56 200 5 -55 200 8 minecraft:packed_mud
execute if score #zs room matches 4 run fill -30 200 7 -28 200 10 minecraft:packed_mud
execute if score #zs room matches 4 run fill -39 200 27 -36 200 29 minecraft:packed_mud
execute if score #zs room matches 4 run fill -60 210 12 -60 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 14 -60 210 14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 210 2 -60 210 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 205 13 -60 206 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill -51 206 0 -48 206 0 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 0 -56 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -49 209 0 -49 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill -58 209 19 -58 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill -55 209 19 -50 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 201 19 -54 204 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -50 204 19 -48 207 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 210 19 -55 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 1 -21 210 5 minecraft:tuff
execute if score #zs room matches 4 run fill -21 204 15 -21 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill -21 204 4 -21 207 9 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 14 -21 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 206 5 -21 208 7 minecraft:calcite
execute if score #zs room matches 4 run fill -34 203 0 -34 203 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 209 0 -26 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 0 -37 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 210 0 -28 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 201 0 -27 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill -40 204 30 -40 207 32 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 30 -40 210 31 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 206 34 -40 206 35 minecraft:tuff
execute if score #zs room matches 4 run fill -40 207 32 -40 207 34 minecraft:andesite
execute if score #zs room matches 4 run fill -21 201 27 -21 202 30 minecraft:calcite
execute if score #zs room matches 4 run fill -21 203 32 -21 204 36 minecraft:andesite
execute if score #zs room matches 4 run fill -21 207 23 -21 208 26 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 33 -21 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 210 39 -28 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 210 39 -30 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 205 39 -35 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -53 201 6 -47 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 8 -54 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 8 -46 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 11 -37 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 12 -43 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 12 -36 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 13 -49 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 13 -44 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 13 -35 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 14 -45 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 14 -35 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 16 -36 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 17 -38 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 18 -43 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 18 -39 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 18 -31 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 18 -25 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 19 -40 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 19 -37 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 19 -32 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 19 -24 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 24 -31 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 24 -25 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 25 -26 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 12 -40 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 12 -40 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 13 -43 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 13 -43 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 13 -39 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 13 -39 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 14 -44 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 14 -44 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 14 -38 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 14 -38 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 18 -26 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 18 -26 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 19 -30 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 19 -30 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 19 -25 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 19 -25 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 20 -31 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 20 -31 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 20 -25 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 20 -25 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 23 -30 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 23 -30 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 23 -26 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 23 -26 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 24 -27 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 24 -27 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 19 -27 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 19 -27 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 20 -30 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -30 203 20 -30 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 20 -26 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 20 -26 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 1 -37 205 1 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -40 206 1 -37 206 1 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 8 -59 206 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -59 207 8 -59 207 8 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 26 -39 206 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -39 207 26 -39 207 26 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 5 -59 206 7 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 207 5 -59 207 7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 8 -37 206 10 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -37 207 8 -37 207 10 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 9 -38 206 9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -38 207 9 -38 207 9 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 9 -36 206 9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 207 9 -36 207 9 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 13 -55 206 15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -55 207 13 -55 207 15 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 14 -56 206 14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -56 207 14 -56 207 14 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 14 -54 206 14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -54 207 14 -54 207 14 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 22 -39 206 25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -39 207 22 -39 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 14 -36 207 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -36 208 14 -36 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 14 -37 207 15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -37 208 14 -37 208 15 minecraft:podzol
execute if score #zs room matches 5 positioned -25 201 33 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 5 positioned -39 201 4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -36 201 25 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned -37 201 29 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned -49 201 15 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned -49 202 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -28 201 3 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 5 positioned -44 201 6 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 5 positioned -55 201 6 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned -24 201 17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -50 202 8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -46 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -35 201 34 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned -32 201 1 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned -36 201 21 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned -36 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -32 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -54 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -31 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -28 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -58 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -59 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -45 202 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -30 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -37 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -38 202 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -27 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -23 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -36 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -26 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -23 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -29 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -37 202 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -25 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -32 202 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -50 202 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -52 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -33 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -30 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -39 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -51 202 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -38 201 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 run setblock -59 208 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -55 208 14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -55 208 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -54 208 14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -39 207 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -39 208 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -39 208 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -39 208 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 207 1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -37 208 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 208 10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -37 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 15 minecraft:cherry_leaves[persistent=true] keep
return 6
