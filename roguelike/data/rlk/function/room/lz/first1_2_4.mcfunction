# 구역 건설 (first1_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill -1 200 -25 0 200 -24 minecraft:gravel
execute if score #zs room matches 4 run fill -10 200 -31 -8 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -25 15 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -28 24 200 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 200 -27 7 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 -34 -8 200 -32 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 201 -34 -20 201 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 209 -27 -20 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 -28 -20 207 -23 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 -24 -20 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -28 -20 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 205 -40 -17 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -16 210 -40 -12 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 206 -40 -7 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 209 -21 -9 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 209 -21 -11 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 205 -21 -17 208 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 15 210 -40 19 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 5 210 -40 7 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 6 202 -40 10 202 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 3 201 -21 7 203 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 8 203 -21 11 204 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 201 -21 6 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 1 210 -21 5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 208 -33 39 208 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 39 209 -25 39 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -24 39 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 207 -28 39 208 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 204 -35 39 206 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 39 209 -40 39 210 -37 minecraft:andesite
execute if score #zs room matches 4 run fill 30 201 -40 30 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 201 -40 20 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 33 205 -40 37 208 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 26 210 -40 28 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 203 -40 33 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 25 209 -21 30 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 29 209 -21 31 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 32 204 -21 34 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 24 202 -21 24 202 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 29 204 -21 30 206 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 26 201 -21 26 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -36 -19 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -34 -17 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -33 -16 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -32 -15 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -32 5 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -32 20 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -32 38 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -31 -14 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -31 1 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -31 15 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -31 20 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -30 17 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -29 -13 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -29 5 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -28 -16 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -27 3 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -27 16 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -34 -18 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -34 -18 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -33 -17 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -32 -16 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -32 -16 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -31 17 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -31 17 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -30 16 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -30 16 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -22 -18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -22 -18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -27 -18 202 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -19 203 -27 -18 203 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -28 3 207 -28 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 3 208 -28 3 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -29 3 207 -29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 2 208 -29 3 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -28 2 207 -28 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 2 208 -28 2 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 22 186 -32 28 199 -27 minecraft:stone
execute if score #zs room matches 5 run fill 19 186 -29 23 199 -23 minecraft:stone
execute if score #zs room matches 6 run fill 27 186 -29 39 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 22 186 -28 25 199 -25 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 -28 28 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 22 186 -26 24 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 23 186 -31 27 186 -28 minecraft:dirt
execute if score #zs room matches 7 run fill 23 187 -31 27 188 -28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 23 189 -31 27 201 -28 minecraft:air
execute if score #zs room matches 7 run fill 20 186 -28 22 186 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 20 187 -28 22 188 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 20 189 -28 22 201 -24 minecraft:air
execute if score #zs room matches 7 run fill 28 186 -28 38 186 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 28 187 -28 38 188 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 28 189 -28 38 201 -24 minecraft:air
execute if score #zs room matches 8 run fill 23 186 -27 24 186 -26 minecraft:dirt
execute if score #zs room matches 8 run fill 23 187 -27 24 188 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 23 189 -27 24 201 -26 minecraft:air
execute if score #zs room matches 8 run fill 27 186 -27 27 186 -24 minecraft:dirt
execute if score #zs room matches 8 run fill 27 187 -27 27 188 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 27 189 -27 27 201 -24 minecraft:air
execute if score #zs room matches 8 run fill 23 186 -25 23 186 -24 minecraft:dirt
execute if score #zs room matches 8 run fill 23 187 -25 23 188 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 23 189 -25 23 201 -24 minecraft:air
execute if score #zs room matches 8 positioned -12 201 -26 run function rlk:room/prop/i_house_a
execute if score #zs room matches 8 positioned -3 201 -25 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned 0 201 -33 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned 19 201 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 2 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -14 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 16 201 -24 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -14 202 -30 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned 30 201 -34 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -7 201 -30 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -11 201 -33 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned -5 201 -22 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 5 201 -34 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 31 201 -32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned -8 201 -32 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 8 positioned 3 201 -22 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 36 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -3 201 -34 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 0 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -11 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -7 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 0 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 29 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 22 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 4 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 19 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 12 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 32 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 25 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 32 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -17 203 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 25 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 34 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 24 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 29 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 22 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -19 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 23 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -16 202 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 0 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 run setblock 2 209 -29 minecraft:cherry_leaves[persistent=true] keep
return 9
