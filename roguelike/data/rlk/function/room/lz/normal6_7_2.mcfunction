# 구역 건설 (normal6_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 53 200 -28 57 200 -26 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 200 -35 56 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 52 200 -29 54 200 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 -32 40 210 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 204 -39 40 207 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 205 -32 40 205 -28 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -25 40 203 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 208 -40 40 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 -29 40 203 -29 minecraft:stone
execute if score #zs room matches 2 run fill 59 209 -26 59 210 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 201 -23 59 210 -23 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 201 -21 59 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 206 -35 59 207 -34 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 208 -35 59 208 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 51 204 -40 51 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 48 205 -40 52 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 44 209 -40 46 209 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 41 210 -40 44 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 203 -40 55 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 42 207 -21 42 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 48 204 -21 52 207 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 46 209 -21 46 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 210 -21 46 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 201 -39 41 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -39 48 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -38 48 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -35 41 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -35 47 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -34 45 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -33 42 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -26 44 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -25 41 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -25 43 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -39 46 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -39 46 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -38 41 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -38 41 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -38 47 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 47 202 -38 47 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -35 45 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -35 45 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -25 42 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -25 42 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -24 41 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -24 41 202 -22 minecraft:podzol
execute if score #zs room matches 2 positioned 42 203 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 45 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 55 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 43 201 -31 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 52 201 -36 run function rlk:room/prop/f_tree_a
return 3
