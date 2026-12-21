# 구역 건설 (normal4_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 -8 16 200 -7 minecraft:packed_mud
execute if score #zs room matches 2 run fill 2 200 -19 6 200 -16 minecraft:gravel
execute if score #zs room matches 2 run fill 8 200 -16 11 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 201 -18 0 203 -15 minecraft:andesite
execute if score #zs room matches 2 run fill 0 203 -7 0 203 -5 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 -17 0 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -7 0 201 -7 minecraft:calcite
execute if score #zs room matches 2 run fill 0 208 -8 0 209 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 -10 19 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -6 19 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -7 19 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 201 -20 19 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 209 -18 19 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 210 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 -20 15 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 12 201 -20 14 201 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 4 209 -20 5 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 210 -1 16 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 208 -1 11 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 201 -1 13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 11 202 -1 11 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 8 201 -1 8 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 201 -1 0 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -6 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -4 17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -2 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -2 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 14 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 14 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -3 5 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -3 5 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -3 14 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -3 14 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 5 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 5 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -2 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -2 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 12 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 12 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 14 207 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 13 208 -17 14 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -2 11 207 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 6 208 -2 11 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 7 201 -19 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 2 positioned 18 201 -16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 1 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 7 204 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 8 202 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 16 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 3 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 10 202 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 16 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 9 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock 8 209 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 13 209 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 13 209 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 14 209 -17 minecraft:short_grass keep
return 3
