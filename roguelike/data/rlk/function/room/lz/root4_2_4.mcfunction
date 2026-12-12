# 구역 건설 (root4_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 -14 31 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 24 200 -9 27 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 -14 20 202 -10 minecraft:calcite
execute if score #zs room matches 2 run fill 20 201 -14 20 204 -9 minecraft:calcite
execute if score #zs room matches 2 run fill 20 204 -13 20 207 -13 minecraft:andesite
execute if score #zs room matches 2 run fill 20 206 -14 20 209 -12 minecraft:andesite
execute if score #zs room matches 2 run fill 39 204 -12 39 206 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 -13 39 210 -13 minecraft:calcite
execute if score #zs room matches 2 run fill 39 205 -20 39 208 -16 minecraft:calcite
execute if score #zs room matches 2 run fill 39 203 -18 39 206 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 210 -4 39 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 205 -20 27 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 34 209 -20 36 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 210 -20 30 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 205 -20 32 207 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 28 209 -20 33 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 21 201 -20 21 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 32 207 -1 34 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 31 206 -1 35 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 23 209 -1 23 209 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 25 206 -1 28 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 210 -1 25 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 21 201 -19 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 32 201 -19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 33 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 21 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 24 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 24 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 38 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 31 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 28 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 22 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 27 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 27 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 29 207 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -16 minecraft:short_grass keep
return 3
