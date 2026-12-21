# 구역 건설 (normal2_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -38 200 9 -34 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -38 200 14 -35 200 15 minecraft:moss_block
execute if score #zs room matches 3 run fill -18 200 3 -17 200 5 minecraft:packed_mud
execute if score #zs room matches 3 run fill -40 210 8 -40 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 12 -40 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 205 12 -40 206 17 minecraft:andesite
execute if score #zs room matches 3 run fill -40 207 1 -40 210 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 205 12 -40 205 12 minecraft:andesite
execute if score #zs room matches 3 run fill -38 210 0 -35 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -23 210 0 -23 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -36 202 0 -32 205 0 minecraft:calcite
execute if score #zs room matches 3 run fill -23 208 0 -21 210 0 minecraft:calcite
execute if score #zs room matches 3 run fill -39 208 0 -34 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 202 0 -37 204 0 minecraft:calcite
execute if score #zs room matches 3 run fill -29 201 19 -29 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -32 209 19 -31 210 19 minecraft:tuff
execute if score #zs room matches 3 run fill -32 209 19 -30 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 204 19 -25 207 19 minecraft:tuff
execute if score #zs room matches 3 run fill -34 206 19 -34 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 202 13 -1 203 16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 209 19 -1 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 205 2 -1 207 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -3 203 0 -3 205 0 minecraft:tuff
execute if score #zs room matches 3 run fill -7 209 0 -4 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 207 0 -10 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -5 208 0 -1 208 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -10 201 0 -10 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -13 209 0 -10 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 204 19 -1 205 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -14 201 19 -10 203 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -9 210 19 -4 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 19 -1 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -25 201 1 -21 201 1 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 2 -25 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 2 -20 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 3 -26 201 6 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 3 -20 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 5 -21 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 6 -25 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 8 -12 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 9 -15 201 14 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 9 -10 201 10 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 10 -9 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 11 -10 201 11 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 12 -8 201 14 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 13 -29 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 15 -28 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 15 -16 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 15 -10 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 16 -26 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 16 -15 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 16 -11 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 17 -16 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 2 -22 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -24 202 2 -22 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 3 -25 201 5 minecraft:dirt
execute if score #zs room matches 3 run fill -25 202 3 -25 202 5 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 3 -21 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -21 202 3 -21 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 10 -12 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 10 -12 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 11 -11 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 11 -11 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 12 -10 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 12 -10 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 18 -19 205 18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -24 206 18 -19 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 14 -28 207 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -28 208 14 -28 208 14 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 13 -27 207 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -27 208 13 -27 208 15 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 14 -26 207 14 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -26 208 14 -26 208 14 minecraft:podzol
execute if score #zs room matches 4 run fill -38 186 0 -32 199 4 minecraft:stone
execute if score #zs room matches 4 run fill -38 186 6 -32 199 12 minecraft:stone
execute if score #zs room matches 5 run fill -37 186 11 -33 199 13 minecraft:stone
execute if score #zs room matches 5 run fill -38 186 14 -32 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -37 186 1 -33 186 3 minecraft:dirt
execute if score #zs room matches 5 run fill -37 187 1 -33 188 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 189 1 -33 201 3 minecraft:air
execute if score #zs room matches 6 run fill -37 186 7 -33 186 11 minecraft:dirt
execute if score #zs room matches 6 run fill -37 187 7 -33 188 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 189 7 -33 201 11 minecraft:air
execute if score #zs room matches 6 run fill -36 186 12 -34 186 12 minecraft:dirt
execute if score #zs room matches 6 run fill -36 187 12 -34 188 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -36 189 12 -34 201 12 minecraft:air
execute if score #zs room matches 6 run fill -37 186 15 -33 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -37 187 15 -33 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 189 15 -33 201 18 minecraft:air
execute if score #zs room matches 6 positioned -7 201 5 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 6 positioned -9 202 13 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -32 201 4 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -21 203 3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -14 203 14 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned -8 201 18 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned -9 202 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -16 202 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -29 201 8 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned -38 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -27 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -17 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -13 202 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -24 202 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -17 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -31 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -26 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -36 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -5 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -8 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -29 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -31 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -37 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 run setblock -28 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -27 209 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -27 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -26 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -23 207 18 minecraft:cherry_leaves[persistent=true] keep
return 7
