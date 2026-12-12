# 구역 건설 (normal18_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 22 200 5 25 200 8 minecraft:gravel
execute if score #zs room matches 5 run fill 48 200 13 49 200 14 minecraft:gravel
execute if score #zs room matches 5 run fill 17 200 21 18 200 22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 35 15 200 37 minecraft:gravel
execute if score #zs room matches 5 run fill 41 200 5 43 200 6 minecraft:packed_mud
execute if score #zs room matches 5 run fill 13 200 34 16 200 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 206 22 0 209 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 204 35 0 204 35 minecraft:andesite
execute if score #zs room matches 5 run fill 0 202 21 0 202 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 5 201 20 5 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 14 203 20 15 204 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 202 20 2 204 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 209 20 15 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 209 20 7 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 203 39 15 203 39 minecraft:calcite
execute if score #zs room matches 5 run fill 7 202 39 12 205 39 minecraft:tuff
execute if score #zs room matches 5 run fill 12 210 39 17 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 208 39 12 208 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 18 201 39 19 204 39 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 1 20 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 4 20 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 14 20 209 18 minecraft:andesite
execute if score #zs room matches 5 run fill 27 201 0 28 202 0 minecraft:andesite
execute if score #zs room matches 5 run fill 33 208 0 38 209 0 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 0 23 201 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 205 0 25 208 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 27 39 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 26 39 207 31 minecraft:tuff
execute if score #zs room matches 5 run fill 39 208 21 39 209 26 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 26 39 210 26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 28 209 39 28 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 201 39 31 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 31 201 39 36 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 35 206 39 39 206 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 207 39 26 208 39 minecraft:calcite
execute if score #zs room matches 5 run fill 27 207 39 32 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 203 14 59 206 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 5 59 210 6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 207 13 59 210 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 15 59 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 6 59 203 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 204 17 59 204 17 minecraft:andesite
execute if score #zs room matches 5 run fill 50 201 0 50 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 54 210 0 55 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 50 210 0 52 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 52 201 0 56 202 0 minecraft:moss_block
execute if score #zs room matches 6 run fill 42 210 19 43 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 51 206 19 52 207 19 minecraft:calcite
execute if score #zs room matches 6 run fill 41 206 19 46 208 19 minecraft:andesite
execute if score #zs room matches 6 run fill 44 201 19 44 202 19 minecraft:moss_block
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 6 run fill 38 201 1 42 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 4 42 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 11 37 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 13 35 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 13 39 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 14 40 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 15 25 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 16 33 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 17 27 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 17 33 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 18 29 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 18 38 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 20 23 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 20 27 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 21 10 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 22 5 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 22 11 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 24 26 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 27 3 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 28 9 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 28 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 29 6 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 29 9 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 33 31 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 38 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 38 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 15 35 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 15 35 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 16 24 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 16 24 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 16 34 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 18 23 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 18 23 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 19 27 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 19 27 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 20 26 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 20 26 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 34 32 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 34 32 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 33 32 201 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 32 202 33 32 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 35 32 201 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 32 202 35 32 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 34 38 202 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 36 203 34 38 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 31 38 202 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 203 31 38 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 34 35 202 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 203 34 35 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 11 43 205 12 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 42 206 11 43 206 12 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 30 8 207 30 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 6 208 30 8 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 31 7 207 31 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 6 208 31 7 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 23 207 17 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 21 208 14 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 29 8 207 29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 7 208 29 8 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 44 186 2 49 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 19 186 30 26 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 45 186 3 48 186 6 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 3 48 188 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 3 48 201 6 minecraft:air
execute if score #zs room matches 8 run fill 20 186 31 25 186 38 minecraft:dirt
execute if score #zs room matches 8 run fill 20 187 31 25 188 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 20 189 31 25 201 38 minecraft:air
execute if score #zs room matches 9 positioned 19 201 25 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 9 positioned 48 201 14 run function rlk:room/prop/i_house_a
execute if score #zs room matches 9 positioned 27 201 29 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 33 201 23 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 56 201 9 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 50 201 9 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 4 201 34 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 4 202 24 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 23 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 14 201 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 27 202 17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 34 202 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 8 202 23 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 23 201 8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 36 202 19 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 49 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 43 201 7 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned 54 201 8 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 36 201 5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 35 204 35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 58 201 15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 4 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 32 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 49 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 14 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 21 203 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 14 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 57 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 41 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 23 202 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 42 202 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 19 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 15 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 33 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 18 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 12 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 57 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 48 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 4 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 21 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 24 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 28 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 25 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 28 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 39 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 54 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 5 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 55 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 56 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 40 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 56 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 24 201 9 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 30 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 48 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 28 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 23 202 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock 6 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 31 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 8 209 30 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 21 209 16 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 209 17 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 209 14 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 209 15 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 209 17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 43 207 11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 43 207 12 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 33 204 31 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 9 run setblock 33 204 32 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 run setblock 34 204 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 34 204 35 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 9 run setblock 35 204 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 36 204 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 36 204 35 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock 37 204 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 37 204 35 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock 38 204 31 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock 38 204 35 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 10 positioned 12 201 34 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned 15 201 34 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned 55 201 15 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned 11 201 31 run function rlk:room/prop/i_sakura
return 10
