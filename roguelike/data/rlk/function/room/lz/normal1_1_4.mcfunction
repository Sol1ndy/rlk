# 구역 건설 (normal1_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -7 11 200 -5 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -10 0 207 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -16 0 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -2 0 208 -2 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 -9 19 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 206 -4 19 208 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 -5 19 209 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 202 -20 15 203 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 3 210 -20 3 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 210 -20 10 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 205 -20 9 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 201 -1 15 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 201 -1 13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 12 209 -1 14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 205 -1 7 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 209 -1 14 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 18 210 -1 19 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -18 14 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 13 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -16 12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -19 14 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -19 14 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -18 13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -18 13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 12 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -17 12 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 6 202 -16 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned 4 201 -9 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 5 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 12 203 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 10 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 5 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 6 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 9 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 1 201 -15 run function rlk:room/prop/i_grass
return 3
