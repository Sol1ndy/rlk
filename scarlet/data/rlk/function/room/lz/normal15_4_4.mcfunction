# 구역 건설 (normal15_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 -36 14 200 -35 minecraft:packed_mud
execute if score #zs room matches 4 run fill 18 200 -39 20 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 18 200 -29 19 200 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 200 -38 1 200 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 200 -28 18 200 -27 minecraft:packed_mud
execute if score #zs room matches 4 run fill 5 200 -37 8 200 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 200 -33 -12 200 -31 minecraft:packed_mud
execute if score #zs room matches 4 run fill -9 200 -33 -8 200 -31 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 206 -26 -20 206 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 -26 -20 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -22 -20 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -20 201 -25 -20 210 -25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 202 -26 -20 202 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -6 201 -40 -1 204 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -40 -11 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -19 208 -40 -16 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -21 -1 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 209 -21 -6 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 205 -21 -6 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 202 -21 -10 204 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -6 201 -21 -5 202 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 12 205 -40 17 208 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 201 -40 7 201 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 15 206 -40 18 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 203 -40 5 203 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 7 210 -40 11 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 203 -21 15 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 13 208 -21 18 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 11 201 -21 15 201 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 5 209 -21 9 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 39 210 -31 39 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -36 39 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -27 39 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 206 -40 28 209 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 31 209 -40 34 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 204 -40 33 207 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 -40 31 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 26 209 -40 26 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 201 -21 34 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 21 201 -21 21 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 24 209 -21 29 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 201 -21 35 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 34 209 -21 35 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 33 201 -21 33 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -30 -8 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -29 -17 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -29 -8 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -28 -18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -28 -7 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -28 37 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -9 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -27 30 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -27 38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -17 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -26 29 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -26 37 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -25 -18 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -25 6 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -25 28 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -24 2 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -24 7 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -23 1 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -23 7 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -23 29 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -29 -12 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -29 -12 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -28 -17 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -28 -17 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -28 -9 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -28 -9 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -26 36 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -26 36 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -25 37 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -25 37 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -24 5 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -24 5 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -24 31 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -24 31 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -24 38 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -24 38 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -23 2 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -23 2 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -23 30 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -23 30 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -39 11 207 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 9 208 -39 11 208 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -28 3 207 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 3 208 -28 3 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -25 29 207 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 29 208 -25 29 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -29 -10 207 -28 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 208 -29 -10 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -28 2 207 -27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 2 208 -28 2 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -26 31 207 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -26 31 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -24 30 207 -24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -24 30 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -11 186 -40 0 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -36 -14 199 -32 minecraft:stone
execute if score #zs room matches 7 run fill -12 186 -36 -10 199 -32 minecraft:stone
execute if score #zs room matches 7 run fill -10 186 -39 -1 186 -33 minecraft:dirt
execute if score #zs room matches 7 run fill -10 187 -39 -1 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -10 189 -39 -1 201 -33 minecraft:air
execute if score #zs room matches 8 run fill -19 186 -35 -15 186 -33 minecraft:dirt
execute if score #zs room matches 8 run fill -19 187 -35 -15 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -19 189 -35 -15 201 -33 minecraft:air
execute if score #zs room matches 8 run fill -11 186 -35 -11 186 -33 minecraft:dirt
execute if score #zs room matches 8 run fill -11 187 -35 -11 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -11 189 -35 -11 201 -33 minecraft:air
execute if score #zs room matches 8 positioned 21 201 -26 run function rlk:room/prop/i_house_a
execute if score #zs room matches 8 positioned 35 202 -28 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned 24 201 -33 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned 3 201 -33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 5 202 -25 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -16 201 -39 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned 22 201 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 17 201 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 28 201 -31 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 8 positioned -14 202 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -12 201 -36 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 13 201 -36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 5 201 -32 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 10 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -4 201 -30 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -13 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 24 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -9 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 30 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -3 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 16 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 15 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 24 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 38 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 11 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -2 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 1 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 20 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 1 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 4 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 13 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 0 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 36 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -2 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 26 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 11 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 31 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 12 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -8 202 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 run setblock -11 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -11 209 -28 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -10 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 2 209 -27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 3 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 3 209 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 29 209 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 29 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 30 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 30 209 -25 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 31 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 positioned 19 201 -27 run function rlk:room/prop/i_sakura_big
return 9
