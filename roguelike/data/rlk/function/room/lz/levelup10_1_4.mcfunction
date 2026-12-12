# 구역 건설 (levelup10_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 8 200 -11 9 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 6 200 -2 10 200 0 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 200 10 13 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 9 200 -11 11 200 -8 minecraft:gravel
execute if score #zs room matches 3 run fill 5 200 -5 8 200 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 200 -8 7 200 -5 minecraft:packed_mud
execute if score #zs room matches 3 run fill 0 202 -10 0 202 -7 minecraft:andesite
execute if score #zs room matches 3 run fill 0 203 -8 0 203 -5 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 210 -18 0 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 -14 0 204 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -18 19 209 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -11 19 210 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -15 19 210 -15 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 209 -9 19 210 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 209 -20 3 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 13 209 -20 17 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 204 -20 12 206 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 2 204 -20 5 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 4 201 -20 4 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 12 205 -20 15 205 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 203 10 0 203 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 10 0 204 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 16 0 204 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 9 0 204 12 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 16 0 209 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 210 11 19 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 7 19 205 7 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 5 19 210 8 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 11 19 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 3 19 210 4 minecraft:andesite
execute if score #zs room matches 4 run fill 9 209 19 14 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 19 3 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 202 19 16 204 19 minecraft:calcite
execute if score #zs room matches 4 run fill 12 209 19 13 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 207 19 6 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 14 201 -8 18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -6 18 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -5 9 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 2 18 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 3 17 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 10 16 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 11 15 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 11 17 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 12 18 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 13 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 15 12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 16 10 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -6 17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -6 17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -5 18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -5 18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -4 16 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -4 16 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -1 18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -1 18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 2 17 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 2 17 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 13 18 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 13 18 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 15 13 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 15 13 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 4 206 7 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 207 6 4 207 7 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -4 18 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 17 208 -4 18 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 10 18 207 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 18 208 10 18 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 9 18 207 9 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 18 208 9 18 208 9 minecraft:podzol
execute if score #zs room matches 4 positioned 6 201 -6 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned 1 201 -5 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 4 positioned 4 201 0 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 9 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 15 202 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 1 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 8 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 4 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 9 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 9 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 4 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 17 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 16 203 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 3 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 12 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 3 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 1 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 14 203 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 2 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 7 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 12 202 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 run setblock 3 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 17 209 -4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 17 209 -3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 10 minecraft:short_grass keep
execute if score #zs room matches 5 positioned 4 201 13 run function rlk:room/prop/i_sakura_big
return 5
