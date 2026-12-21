# 구역 건설 (levelup1_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -28 14 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 3 200 -30 6 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 203 -27 0 205 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 201 -24 0 210 -24 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 209 -34 0 210 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -40 0 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 207 -29 19 209 -24 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -35 19 210 -35 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 201 -29 19 210 -29 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 201 -25 19 201 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 17 201 -40 17 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 16 207 -40 19 209 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 207 -40 11 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 3 201 -21 3 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill 7 202 -21 9 205 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -21 3 204 -21 minecraft:stone
execute if score #zs room matches 2 run fill 2 201 -21 2 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -39 1 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -39 8 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -39 14 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -38 8 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -38 11 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -38 15 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -37 5 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -37 7 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -37 10 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -37 16 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -36 9 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -36 13 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -39 6 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -39 6 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -38 1 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -38 1 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -38 7 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -38 7 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -37 6 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -37 6 202 -37 minecraft:podzol
execute if score #zs room matches 2 positioned 9 201 -24 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 11 202 -37 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned 6 201 -27 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 13 202 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 202 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 6 203 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 9 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 5 201 -32 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 14 201 -30 run function rlk:room/prop/f_grass
return 3
