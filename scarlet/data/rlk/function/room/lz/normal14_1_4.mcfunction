# 구역 건설 (normal14_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -6 14 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 200 -10 11 200 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 200 -6 13 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 206 -12 0 207 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -6 0 206 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 -3 0 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 -13 19 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 -11 19 203 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 -17 19 205 -12 minecraft:calcite
execute if score #zs room matches 2 run fill 19 206 -13 19 209 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 19 206 -4 19 208 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 14 210 -20 18 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 202 -20 15 203 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 13 210 -20 17 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 201 -20 3 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 10 203 -1 15 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 209 -1 5 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -1 0 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 5 201 -1 5 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 12 209 -1 13 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -4 18 205 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 18 206 -4 18 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -7 18 205 -5 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 2 positioned 13 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 5 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 5 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 3 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 17 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 2 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 7 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 18 207 -7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 207 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 207 -5 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 207 -4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 207 -3 minecraft:cherry_leaves[persistent=true] keep
return 3
