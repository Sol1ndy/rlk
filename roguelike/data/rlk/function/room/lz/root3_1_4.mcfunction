# 구역 건설 (root3_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -4 200 -3 -1 200 -2 minecraft:packed_mud
execute if score #zs room matches 3 run fill -11 200 -8 -7 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -1 200 -13 2 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 -4 -10 200 -3 minecraft:packed_mud
execute if score #zs room matches 3 run fill -20 210 -16 -20 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 -10 -20 208 -8 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -15 -20 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -7 -20 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 -9 -20 210 -8 minecraft:calcite
execute if score #zs room matches 4 run fill -9 209 -20 -5 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 210 -20 -9 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 209 -20 -8 209 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -13 210 -20 -8 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 -20 -20 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -14 203 -20 -10 204 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -19 202 -1 -19 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -19 209 -1 -14 209 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 -1 -18 208 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -3 208 -1 -3 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 203 -4 19 206 -4 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -18 19 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 208 -16 19 210 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 19 203 -5 19 206 -3 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -20 0 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 11 210 -20 14 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 6 208 -20 10 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 210 -20 15 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 16 210 -1 17 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 205 -1 19 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 209 -1 17 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -9 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -19 18 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -18 18 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -16 3 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -15 12 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -13 -18 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 16 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 16 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -18 9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -18 17 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -18 17 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 13 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -17 13 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -16 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -16 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 3 206 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 207 -19 3 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -19 2 206 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 0 207 -19 2 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 3 206 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 207 -18 3 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 positioned -16 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 16 202 -17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -17 201 -5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -16 202 -19 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned 10 203 -19 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -10 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 10 203 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 10 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -3 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 5 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 13 202 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -13 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -16 202 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 4 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -13 202 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 8 202 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 7 202 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -12 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -2 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -5 201 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -10 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 6 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 run setblock -16 209 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 -17 minecraft:cherry_leaves[persistent=true] keep
return 5
