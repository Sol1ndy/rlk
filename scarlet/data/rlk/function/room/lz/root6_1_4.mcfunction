# 구역 건설 (root6_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -18 200 17 -17 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -9 200 12 -5 200 14 minecraft:moss_block
execute if score #zs room matches 3 run fill -13 200 -15 -9 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -12 200 2 -11 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 200 -9 -8 200 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -9 -20 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -6 -20 210 -6 minecraft:calcite
execute if score #zs room matches 3 run fill -20 206 -19 -20 208 -15 minecraft:andesite
execute if score #zs room matches 3 run fill -20 209 -16 -20 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -6 -20 204 -2 minecraft:calcite
execute if score #zs room matches 3 run fill -1 207 -6 -1 208 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 209 -8 -1 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -10 -1 210 -9 minecraft:andesite
execute if score #zs room matches 3 run fill -1 208 -20 -1 209 -16 minecraft:andesite
execute if score #zs room matches 4 run fill -1 207 -5 -1 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -12 210 -20 -12 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 201 -20 -10 204 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -4 209 -20 -1 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 8 -20 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 10 -20 210 10 minecraft:calcite
execute if score #zs room matches 4 run fill -20 203 8 -20 204 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 209 2 -20 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 12 -1 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 208 15 -1 209 19 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 14 -1 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 17 -1 210 17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -15 210 19 -11 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 206 19 -1 206 19 minecraft:calcite
execute if score #zs room matches 4 run fill -1 203 19 -1 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -19 209 19 -16 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 210 19 -11 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -1 -4 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 4 -16 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 8 -3 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -4 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -6 -17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -4 -16 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -4 -16 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -5 -18 202 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -5 -18 203 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -4 -17 202 2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -4 -17 203 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -6 -2 205 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -2 206 -6 -2 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 7 -16 205 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -17 206 7 -16 206 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -4 -2 205 -3 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -2 206 -4 -2 206 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -18 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -19 208 0 -18 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 2 -18 207 5 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -19 208 2 -18 208 5 minecraft:podzol
execute if score #zs room matches 4 positioned -19 201 -16 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned -16 201 18 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 4 positioned -5 202 0 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -19 201 15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -7 201 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -18 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -17 202 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -3 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -16 202 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -17 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -3 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -19 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -6 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -15 201 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -16 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -15 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 202 5 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -7 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -6 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -11 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -2 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -18 201 -17 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 run setblock -19 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 5 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 209 0 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 209 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 209 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 209 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -2 207 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -2 207 -4 minecraft:cherry_leaves[persistent=true] keep
return 5
