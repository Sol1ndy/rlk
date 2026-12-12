# 구역 건설 (normal5_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 4 200 23 6 200 26 minecraft:gravel
execute if score #zs room matches 3 run fill 1 200 35 2 200 36 minecraft:gravel
execute if score #zs room matches 3 run fill 9 200 33 11 200 35 minecraft:packed_mud
execute if score #zs room matches 3 run fill 0 201 4 0 201 5 minecraft:andesite
execute if score #zs room matches 3 run fill 0 204 3 0 206 4 minecraft:andesite
execute if score #zs room matches 3 run fill 0 209 17 0 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 1 0 210 6 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 12 0 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 0 210 12 0 210 16 minecraft:andesite
execute if score #zs room matches 3 run fill 19 203 13 19 206 17 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 12 19 210 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 207 5 19 209 6 minecraft:andesite
execute if score #zs room matches 3 run fill 19 209 15 19 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 201 0 13 201 0 minecraft:tuff
execute if score #zs room matches 3 run fill 6 205 0 9 205 0 minecraft:andesite
execute if score #zs room matches 3 run fill 9 202 0 13 203 0 minecraft:andesite
execute if score #zs room matches 3 run fill 0 206 31 0 208 35 minecraft:tuff
execute if score #zs room matches 3 run fill 0 209 35 0 210 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 22 0 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 206 21 19 207 21 minecraft:andesite
execute if score #zs room matches 3 run fill 19 201 23 19 202 24 minecraft:tuff
execute if score #zs room matches 3 run fill 19 202 28 19 205 32 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 209 27 19 210 29 minecraft:andesite
execute if score #zs room matches 3 run fill 19 210 23 19 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 4 210 39 9 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 201 39 3 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 2 209 39 7 210 39 minecraft:calcite
execute if score #zs room matches 3 run fill 15 204 39 19 204 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill 1 210 39 5 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 39 4 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 3 run fill 1 201 3 3 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 5 2 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 12 13 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 13 3 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 13 12 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 16 18 201 20 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 21 15 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 25 14 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 27 15 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 28 18 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 21 16 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 21 16 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 25 15 201 26 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 25 15 202 26 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 26 16 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 26 16 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 27 18 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 17 202 27 18 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 25 16 202 25 minecraft:dirt
execute if score #zs room matches 3 run fill 16 203 25 16 203 25 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 26 18 202 26 minecraft:dirt
execute if score #zs room matches 3 run fill 17 203 26 18 203 26 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 17 1 206 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 1 207 17 1 207 19 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 22 1 206 22 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 1 207 22 1 207 22 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 20 1 206 21 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 1 207 20 1 207 21 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 21 17 207 21 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 17 208 21 17 208 21 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 24 18 207 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 18 208 24 18 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 21 18 207 23 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 18 208 21 18 208 23 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 22 17 207 25 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 17 208 22 17 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 4 186 6 11 199 11 minecraft:stone
execute if score #zs room matches 3 run fill 0 186 31 12 199 35 minecraft:stone
execute if score #zs room matches 4 run fill 14 186 31 19 199 35 minecraft:stone
execute if score #zs room matches 5 run fill 5 186 7 10 186 10 minecraft:dirt
execute if score #zs room matches 5 run fill 5 187 7 10 188 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 189 7 10 201 10 minecraft:air
execute if score #zs room matches 6 run fill 1 186 32 11 186 34 minecraft:dirt
execute if score #zs room matches 6 run fill 1 187 32 11 188 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 1 189 32 11 201 34 minecraft:air
execute if score #zs room matches 6 run fill 15 186 32 18 186 34 minecraft:dirt
execute if score #zs room matches 6 run fill 15 187 32 18 188 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 15 189 32 18 201 34 minecraft:air
execute if score #zs room matches 6 positioned 8 201 35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 4 201 10 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 14 201 35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 4 201 35 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 1 201 1 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 8 201 25 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned 4 201 14 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 11 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 4 201 21 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 18 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 6 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 2 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 17 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 11 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 18 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 17 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 13 202 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 12 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 12 202 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 14 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 13 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 2 201 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 7 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 10 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 5 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 12 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock 1 208 18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 20 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 21 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 21 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 21 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 209 24 minecraft:cherry_leaves[persistent=true] keep
return 7
