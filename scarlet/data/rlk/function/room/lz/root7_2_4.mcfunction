# 구역 건설 (root7_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 -9 34 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 23 200 -12 25 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 35 200 -13 36 200 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -19 20 210 -19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 205 -2 20 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 20 207 -16 20 208 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 -8 20 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -10 20 210 -10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 210 -18 20 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 206 -12 39 208 -9 minecraft:calcite
execute if score #zs room matches 2 run fill 39 202 -14 39 202 -10 minecraft:andesite
execute if score #zs room matches 2 run fill 39 207 -11 39 209 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 34 205 -20 37 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -20 20 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 24 205 -20 26 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 32 210 -1 37 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 33 206 -1 37 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 20 210 -1 21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 36 209 -1 39 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 201 -1 25 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 22 209 -1 23 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 28 201 -19 28 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -17 25 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -19 27 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -19 27 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -18 26 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 -18 26 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -17 26 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -17 26 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -19 26 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 21 203 -19 26 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -3 32 205 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 30 206 -3 32 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -3 29 205 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 29 206 -3 29 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 31 206 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 30 207 -17 31 207 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 -6 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 31 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 36 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 30 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 38 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 35 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 22 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 36 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 29 207 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 208 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 207 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 32 207 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 32 207 -2 minecraft:short_grass keep
return 3
