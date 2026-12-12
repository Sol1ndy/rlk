# 구역 건설 (normal6_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 20 -1 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 5 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 1 200 3 5 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 200 2 17 200 3 minecraft:packed_mud
execute if score #zs room matches 5 run fill -16 200 4 -13 200 6 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 19 -13 200 21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -14 200 10 -13 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 5 200 22 6 200 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 200 16 18 200 17 minecraft:packed_mud
execute if score #zs room matches 5 run fill -11 200 3 -10 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 200 19 -16 200 21 minecraft:gravel
execute if score #zs room matches 5 run fill -20 202 11 -20 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 10 -20 210 10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -20 209 10 -20 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 209 0 -3 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -6 202 0 -6 203 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 207 0 -11 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -4 209 0 -4 209 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 208 0 -12 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -20 209 21 -20 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 202 26 -20 203 30 minecraft:calcite
execute if score #zs room matches 5 run fill -20 209 32 -20 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 31 -20 210 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -3 210 39 -2 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 204 39 -5 206 39 minecraft:andesite
execute if score #zs room matches 5 run fill -5 201 39 -2 203 39 minecraft:calcite
execute if score #zs room matches 5 run fill -13 209 39 -11 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 205 39 -6 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 39 -2 204 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 209 12 19 209 14 minecraft:tuff
execute if score #zs room matches 5 run fill 19 205 2 19 207 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 17 19 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 207 6 19 207 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 16 19 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 14 19 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 0 1 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 7 210 0 11 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 10 210 0 13 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 204 0 10 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill 5 210 0 5 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill 19 203 29 19 205 31 minecraft:andesite
execute if score #zs room matches 5 run fill 19 208 35 19 208 37 minecraft:calcite
execute if score #zs room matches 5 run fill 19 201 35 19 210 35 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 19 209 26 19 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 210 39 17 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 210 39 18 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 206 39 4 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 6 207 39 8 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 39 0 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 38 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 0 201 9 3 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 10 0 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 11 4 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 14 -1 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 14 3 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 15 -6 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 15 2 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 16 -5 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 22 -7 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 23 -12 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 24 6 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 25 -11 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 25 -1 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 25 8 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 26 -10 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 26 -2 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 26 4 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 26 8 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 27 -9 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 27 -5 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 27 3 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 28 -3 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 28 2 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 29 -4 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 29 1 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 31 7 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 10 2 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 10 2 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 11 3 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 11 3 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 14 0 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 0 202 14 0 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 22 -6 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 22 -6 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 23 -7 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 23 -7 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 25 -7 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 25 -7 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 25 -5 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 25 -5 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 26 -7 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill -9 202 26 -7 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 26 7 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 26 7 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 27 -8 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 27 -8 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 27 4 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 27 4 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 28 -9 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -9 202 28 -9 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 28 -5 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 28 -5 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 28 3 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 28 3 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 7 4 205 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 206 7 4 206 8 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 8 -9 206 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -11 207 8 -9 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 9 -10 206 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -11 207 9 -10 207 9 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 7 -9 206 7 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -10 207 7 -9 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 1 6 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 6 208 1 6 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 2 2 207 2 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 2 208 2 2 208 2 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 9 12 207 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 208 9 12 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 28 -6 207 28 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -6 208 28 -6 208 28 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 1 5 207 1 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 2 208 1 5 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 2 6 207 2 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 208 2 6 208 2 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 9 11 207 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 11 208 9 11 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 27 -6 207 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -7 208 27 -6 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 28 -7 207 28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -7 208 28 -7 208 28 minecraft:podzol
execute if score #zs room matches 6 run fill -15 186 14 -8 199 20 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 31 -11 199 36 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 31 0 199 36 minecraft:stone
execute if score #zs room matches 8 run fill -14 186 15 -9 186 19 minecraft:dirt
execute if score #zs room matches 8 run fill -14 187 15 -9 188 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -14 189 15 -9 201 19 minecraft:air
execute if score #zs room matches 9 run fill -19 186 32 -12 186 35 minecraft:dirt
execute if score #zs room matches 9 run fill -19 187 32 -12 188 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -19 189 32 -12 201 35 minecraft:air
execute if score #zs room matches 9 run fill -8 186 32 -1 186 35 minecraft:dirt
execute if score #zs room matches 9 run fill -8 187 32 -1 188 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 32 -1 201 35 minecraft:air
execute if score #zs room matches 10 positioned -14 201 24 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 10 positioned 13 201 16 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 10 positioned 2 201 34 run function rlk:room/prop/i_house_b
execute if score #zs room matches 10 positioned -5 202 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 8 201 11 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 10 positioned -8 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 10 201 29 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned 6 201 17 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned 4 201 15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -15 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -2 202 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 15 201 7 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -11 201 36 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -16 201 9 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 10 positioned -15 201 6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -6 202 19 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -19 201 3 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -1 201 36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -17 201 17 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -4 201 11 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned 9 201 4 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -19 201 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 0 201 29 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 10 positioned -8 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 201 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 13 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 11 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 0 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 2 203 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -8 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -4 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 0 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 10 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -12 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 3 203 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -19 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 12 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -14 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 17 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 18 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 14 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 14 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 8 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 11 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -15 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -12 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 18 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 2 203 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 run setblock -11 208 9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -10 208 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -9 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 208 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -7 209 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -6 209 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -6 209 28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 2 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 207 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 207 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 4 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 207 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 5 209 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 5 209 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 209 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 12 209 10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -3 201 5 run function rlk:room/prop/i_sakura_big
return 11
