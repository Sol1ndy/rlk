# 구역 건설 (normal2_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 27 200 -9 28 200 -8 minecraft:packed_mud
execute if score #zs room matches 2 run fill 31 200 -10 35 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill 20 210 -11 20 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 207 -9 20 209 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -14 20 210 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -6 39 210 -6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 201 -5 39 210 -5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 206 -10 39 209 -10 minecraft:andesite
execute if score #zs room matches 2 run fill 39 201 -9 39 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 205 -17 39 208 -15 minecraft:andesite
execute if score #zs room matches 2 run fill 26 202 -20 29 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 36 204 -20 37 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 28 204 -20 33 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 24 207 -20 29 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 206 -20 20 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 210 -20 23 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 37 208 -1 38 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 21 209 -1 26 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 24 201 -1 24 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 36 210 -1 36 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 210 -1 35 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 24 209 -1 28 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 35 203 -2 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 2 positioned 29 202 -15 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 22 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 22 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 28 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 38 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 22 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 38 203 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 30 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 30 202 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 24 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 28 209 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 29 209 -2 minecraft:cherry_leaves[persistent=true] keep
return 3
