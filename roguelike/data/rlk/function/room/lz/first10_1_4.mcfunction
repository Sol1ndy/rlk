# 구역 건설 (first10_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 -12 18 200 -9 minecraft:packed_mud
execute if score #zs room matches 2 run fill 2 200 -5 6 200 -4 minecraft:packed_mud
execute if score #zs room matches 2 run fill 5 200 -14 8 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 200 -16 18 200 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -6 0 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -10 0 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -19 0 210 -19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 205 -5 0 206 -4 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -19 19 210 -18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -15 19 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -18 19 210 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 207 -20 19 207 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 3 204 -20 5 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 4 209 -20 4 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 210 -20 16 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 205 -20 15 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 16 205 -1 16 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 205 -1 6 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 13 202 -1 13 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -1 4 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 201 -1 5 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 12 201 -5 13 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -4 11 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 18 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 12 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -3 18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -3 18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 16 205 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 15 206 -19 16 206 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -19 14 205 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 13 206 -19 14 206 -19 minecraft:podzol
execute if score #zs room matches 2 positioned 5 201 -5 run function rlk:room/prop/i_shop
execute if score #zs room matches 2 positioned 3 201 -14 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 10 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 16 202 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 10 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 6 201 -17 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 1 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 9 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 12 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 12 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 13 207 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 14 207 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 15 207 -19 minecraft:short_grass keep
execute if score #zs room matches 3 positioned 12 201 -15 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 3 positioned 11 201 -16 run function rlk:room/prop/i_flower
return 3
