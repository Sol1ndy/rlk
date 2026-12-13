# 구역 건설 (normal13_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -30 11 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 2 200 -35 5 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 201 -29 0 210 -29 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 -31 0 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 -22 0 207 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 -36 0 204 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 203 -25 0 206 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 -21 19 202 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 206 -36 19 208 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 210 -25 19 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -30 19 203 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 9 209 -40 10 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 210 -40 1 210 -40 minecraft:stone
execute if score #zs room matches 2 run fill 13 204 -40 15 205 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 3 201 -40 3 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 206 -21 2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 8 209 -21 9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 201 -21 11 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill 6 209 -21 10 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 -23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 12 201 -35 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 9 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 17 203 -24 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 14 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 14 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 12 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 1 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 9 201 -22 run function rlk:room/prop/f_grass
return 3
