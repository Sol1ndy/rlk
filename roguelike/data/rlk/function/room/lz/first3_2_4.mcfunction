# 구역 건설 (first3_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 8 200 10 9 200 12 minecraft:packed_mud
execute if score #zs room matches 4 run fill -2 200 24 0 200 26 minecraft:packed_mud
execute if score #zs room matches 4 run fill -17 200 31 -14 200 33 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 200 27 14 200 30 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 200 27 -16 200 28 minecraft:packed_mud
execute if score #zs room matches 4 run fill 14 200 22 17 200 25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 206 20 -20 207 23 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 30 -20 210 34 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 23 -20 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 31 -20 210 31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 209 23 -20 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 27 -20 207 31 minecraft:andesite
execute if score #zs room matches 4 run fill -8 201 20 -8 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -4 203 20 -1 205 20 minecraft:tuff
execute if score #zs room matches 4 run fill -7 209 20 -6 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 206 39 -13 206 39 minecraft:calcite
execute if score #zs room matches 4 run fill -9 207 39 -9 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -9 208 39 -4 208 39 minecraft:andesite
execute if score #zs room matches 4 run fill -6 206 39 -1 207 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 208 39 -5 208 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 15 0 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 17 0 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 11 0 207 11 minecraft:calcite
execute if score #zs room matches 4 run fill 0 204 4 0 207 8 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 9 19 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 8 19 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 15 19 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 4 19 206 9 minecraft:andesite
execute if score #zs room matches 4 run fill 10 202 0 14 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill 6 203 0 11 206 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 202 0 11 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 31 19 210 31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 201 26 19 210 26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 210 25 19 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 207 39 10 207 39 minecraft:andesite
execute if score #zs room matches 4 run fill 2 206 39 3 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill 1 203 39 1 205 39 minecraft:tuff
execute if score #zs room matches 4 run fill 16 205 39 17 208 39 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 39 8 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 15 201 1 15 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 8 14 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 18 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 9 11 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 10 17 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 26 17 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 28 15 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 31 5 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -5 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 32 4 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 33 -4 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 33 18 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 34 17 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 35 13 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 37 12 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 38 12 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 1 18 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 1 18 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 7 18 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 7 18 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 28 18 201 32 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 28 18 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -6 206 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -6 207 28 -6 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 206 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -7 207 28 -7 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 207 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 208 23 12 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 38 7 207 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 208 38 7 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 207 24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 11 208 23 11 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 38 5 207 38 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 3 208 38 5 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 186 12 19 199 20 minecraft:stone
execute if score #zs room matches 5 run fill -18 186 20 -12 199 25 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 27 -12 199 33 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 34 -10 199 39 minecraft:stone
execute if score #zs room matches 7 run fill 13 186 13 18 186 19 minecraft:dirt
execute if score #zs room matches 7 run fill 13 187 13 18 188 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 8 run fill -17 186 21 -13 186 24 minecraft:dirt
execute if score #zs room matches 8 run fill -17 187 21 -13 188 24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 8 run fill -17 186 28 -13 186 32 minecraft:dirt
execute if score #zs room matches 8 run fill -17 187 28 -13 188 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 8 run fill -19 186 35 -11 186 38 minecraft:dirt
execute if score #zs room matches 9 run fill -19 187 35 -11 188 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 9 positioned 13 201 5 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 9 positioned 4 202 32 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 0 201 29 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 4 201 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 16 202 7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -3 201 21 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 9 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 0 201 32 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 8 201 9 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 10 201 17 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 18 201 35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -10 201 29 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 8 201 20 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 9 positioned -4 202 34 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 11 201 8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 2 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 4 201 21 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 13 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 8 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -10 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 17 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 15 202 28 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -3 202 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 11 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 18 201 19 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 6 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 16 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 12 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 7 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 10 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 9 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 9 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 12 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -12 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 6 201 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 16 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 7 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -5 202 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 8 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -12 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 17 202 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 18 201 38 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 run setblock -7 208 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -7 208 29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -6 208 28 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 3 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 11 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 12 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 12 209 24 minecraft:short_grass keep
execute if score #zs room matches 10 positioned 7 201 18 run function rlk:room/prop/i_sakura_big
return 10
