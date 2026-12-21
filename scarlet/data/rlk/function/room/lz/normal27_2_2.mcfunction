# 구역 건설 (normal27_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -36 15 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 207 -37 0 209 -34 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -39 0 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -33 0 210 -33 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 201 -30 0 202 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 203 -36 0 205 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -29 19 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -25 19 202 -23 minecraft:stone
execute if score #zs room matches 2 run fill 19 205 -23 19 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 205 -40 12 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 210 -40 14 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 -40 11 203 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 206 -40 5 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 5 203 -40 7 204 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -21 5 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 210 -21 9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 201 -21 1 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 201 -21 4 202 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 207 -21 13 209 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 9 205 -21 9 206 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -30 2 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -29 1 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -29 4 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -28 5 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -23 2 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -28 3 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -28 3 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -27 3 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -27 3 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -26 2 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -26 2 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -31 4 206 -30 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 -31 4 207 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -22 1 207 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 208 -22 1 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -27 1 207 -23 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -27 1 208 -23 minecraft:podzol
execute if score #zs room matches 2 positioned 7 201 -24 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 10 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 16 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 15 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 -35 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 3 201 -34 run function rlk:room/prop/f_tree_a
return 3
