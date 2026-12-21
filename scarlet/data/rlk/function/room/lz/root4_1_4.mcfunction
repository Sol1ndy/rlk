# 구역 건설 (root4_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 5 200 -9 9 200 -8 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 200 -8 10 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -8 200 -9 -5 200 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 200 -17 -3 200 -14 minecraft:packed_mud
execute if score #zs room matches 3 run fill 8 200 -4 12 200 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 200 -18 -17 200 -17 minecraft:gravel
execute if score #zs room matches 3 run fill -20 202 -18 -20 203 -17 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 205 -14 -20 208 -9 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -18 -20 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -10 -20 210 -10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 209 -18 -20 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -20 -15 201 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -7 210 -20 -6 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 205 -20 -8 206 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 201 -20 -5 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -7 209 -20 -2 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -20 -17 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -1 -19 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 209 -1 -7 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 204 -1 -5 204 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -4 19 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -15 19 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -1 19 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 19 205 -6 19 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 2 209 -20 2 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 11 207 -20 15 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 16 201 -20 16 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 3 201 -20 3 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 1 210 -1 3 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 204 -1 7 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 2 210 -1 3 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 13 205 -1 15 207 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 203 -1 11 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 10 201 -19 10 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -16 -1 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -15 -13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -15 4 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -15 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -15 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -8 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -3 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -2 -19 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 3 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -19 3 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -18 8 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -18 8 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -16 1 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 0 202 -16 1 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -15 5 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -15 5 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -6 -16 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -19 5 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 4 208 -19 5 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -19 1 207 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -2 208 -19 1 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 9 207 -19 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 6 208 -19 9 208 -19 minecraft:podzol
execute if score #zs room matches 4 positioned -2 201 -5 run function rlk:room/prop/i_shop
execute if score #zs room matches 4 positioned -5 201 -11 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -16 201 -17 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -6 201 -6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -17 202 -9 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -14 201 -5 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned -2 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 14 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -9 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -9 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 3 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 14 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -18 203 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 4 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 10 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 12 201 -17 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 5 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 2 201 -8 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 1 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 14 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -9 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 5 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -5 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 14 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 run setblock -2 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -2 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -1 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -1 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 0 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 0 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 6 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 9 209 -19 minecraft:cherry_leaves[persistent=true] keep
return 5
