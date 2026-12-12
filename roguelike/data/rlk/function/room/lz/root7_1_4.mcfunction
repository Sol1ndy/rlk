# 구역 건설 (root7_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -6 200 -15 -2 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -5 200 -8 -4 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -18 200 -10 -14 200 -9 minecraft:gravel
execute if score #zs room matches 3 run fill -20 209 -19 -20 210 -19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -10 -20 210 -10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 210 -12 -20 210 -8 minecraft:andesite
execute if score #zs room matches 3 run fill -20 209 -15 -20 210 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -20 208 -8 -20 208 -8 minecraft:tuff
execute if score #zs room matches 3 run fill -16 201 -20 -13 203 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -14 210 -20 -14 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 208 -20 -15 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 208 -1 -17 209 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -11 207 -1 -8 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -10 201 -1 -10 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 19 207 -6 19 207 -5 minecraft:andesite
execute if score #zs room matches 3 run fill 19 203 -10 19 206 -5 minecraft:calcite
execute if score #zs room matches 3 run fill 19 203 -17 19 204 -12 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -7 19 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 -5 19 206 -4 minecraft:calcite
execute if score #zs room matches 4 run fill 19 208 -2 19 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 16 209 -20 19 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 2 210 -20 5 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 201 -20 14 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 17 201 -20 17 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 17 206 -1 19 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 14 208 -1 16 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 8 207 -1 9 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 9 201 -19 15 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -18 16 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -6 -18 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -10 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -10 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -15 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -15 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -5 -18 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -5 -18 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -12 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -5 -12 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 5 205 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 206 -19 5 206 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 2 205 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 2 206 -19 2 206 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 5 205 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 206 -18 5 206 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 206 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -9 207 -19 -7 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -19 -10 206 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -11 207 -19 -10 207 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -7 206 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -9 207 -18 -7 207 -18 minecraft:podzol
execute if score #zs room matches 4 positioned -16 201 -14 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 4 positioned 7 201 -5 run function rlk:room/prop/i_shop
execute if score #zs room matches 4 positioned 1 201 -4 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 4 positioned 11 202 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -4 201 -17 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned 18 201 -2 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 18 201 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -4 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -14 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 8 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -8 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -4 201 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -18 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 8 201 -9 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -7 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 15 201 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 0 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -12 203 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -17 203 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 15 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 run setblock -10 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 208 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -9 208 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -7 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -7 208 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 207 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 207 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 207 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 207 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 207 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 5 207 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 207 -18 minecraft:cherry_leaves[persistent=true] keep
return 5
