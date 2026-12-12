# 구역 건설 (normal7_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 -33 13 200 -30 minecraft:packed_mud
execute if score #zs room matches 4 run fill 2 200 -9 3 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -13 13 200 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 -23 18 200 -21 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 28 200 -5 30 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 2 200 -26 5 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 -33 6 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 -38 7 200 -35 minecraft:packed_mud
execute if score #zs room matches 4 run fill 0 206 -39 0 208 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 -38 0 210 -38 minecraft:tuff
execute if score #zs room matches 4 run fill 0 209 -26 0 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -40 0 201 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 0 205 -35 0 206 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -32 19 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -26 19 206 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -24 19 202 -24 minecraft:andesite
execute if score #zs room matches 4 run fill 6 210 -40 7 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 203 -40 6 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 7 209 -40 7 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 201 -40 17 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 0 201 -7 0 203 -3 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 -17 0 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -12 0 202 -7 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -13 0 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -18 0 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 0 202 -7 0 203 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 1 202 -1 6 205 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 11 210 -1 14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 209 -1 12 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 201 -1 13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 39 205 -20 39 205 -16 minecraft:andesite
execute if score #zs room matches 4 run fill 39 202 -17 39 204 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 -7 39 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 39 202 -18 39 203 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 39 210 -7 39 210 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -6 39 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 207 -20 37 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 21 210 -20 22 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 23 210 -20 27 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 209 -20 33 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 30 201 -20 31 202 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 23 208 -1 25 209 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 20 201 -1 20 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 33 207 -1 37 209 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 23 203 -1 25 203 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 16 201 -34 18 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -33 15 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -20 7 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -19 2 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -19 8 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -17 4 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -17 10 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 6 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 17 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -14 5 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -14 19 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -13 15 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -13 19 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -12 1 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -12 19 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -9 21 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -7 19 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -7 24 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -6 16 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -5 18 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -4 27 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -13 16 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -13 16 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -12 18 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -12 18 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -9 19 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -9 19 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -5 24 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -5 24 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -4 25 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -4 25 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 206 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 1 207 -14 1 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 36 206 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 31 207 -3 36 207 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -18 1 206 -15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 1 207 -18 1 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -17 6 206 -16 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 5 207 -17 6 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 -28 19 199 -20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -27 18 186 -21 minecraft:dirt
execute if score #zs room matches 6 run fill 11 187 -27 18 188 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 7 positioned 11 201 -34 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 7 positioned 26 201 -11 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 7 positioned 30 201 -6 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 21 201 -17 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 7 positioned 10 201 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 18 202 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 38 201 -15 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned 3 201 -30 run function rlk:room/prop/i_shop
execute if score #zs room matches 7 positioned 32 201 -8 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 9 201 -20 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 4 202 -19 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 17 203 -7 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 4 201 -33 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 28 201 -15 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 29 201 -8 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 15 201 -39 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 4 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 14 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 1 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 8 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 32 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 31 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 17 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 15 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 4 202 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 37 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 3 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 20 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 1 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 38 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 21 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 10 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 11 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 4 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 2 202 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 32 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 2 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 1 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 run setblock 1 208 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 5 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 208 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 208 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 208 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 34 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 208 -2 minecraft:short_grass keep
return 8
