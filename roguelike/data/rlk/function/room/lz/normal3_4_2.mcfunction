# 구역 건설 (normal3_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 51 200 47 55 200 50 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 52 200 49 56 200 51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 207 44 40 209 44 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 209 51 40 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 48 59 201 52 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 59 203 46 59 203 50 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 52 59 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 47 59 210 48 minecraft:stone
execute if score #zs room matches 2 run fill 59 202 52 59 205 54 minecraft:cobblestone
execute if score #zs room matches 2 run fill 54 203 40 57 204 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 42 210 40 46 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 203 40 52 205 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 210 40 58 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 208 59 51 210 59 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 59 45 202 59 minecraft:stone
execute if score #zs room matches 2 run fill 47 209 59 49 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 43 201 41 43 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 46 45 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 47 45 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 51 44 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 41 42 201 42 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 41 42 202 42 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 43 42 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 43 42 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 46 43 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 46 43 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 47 44 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 44 202 47 44 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 48 41 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 48 41 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 49 43 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 49 43 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 43 41 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill 41 203 43 41 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 46 42 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 42 203 46 42 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 47 43 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 43 203 47 43 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:podzol
execute if score #zs room matches 2 positioned 56 201 44 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 56 201 51 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 51 201 47 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 58 201 50 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 56 201 47 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 3 positioned 45 201 55 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 3 positioned 46 201 54 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 49 201 52 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 51 201 52 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 47 201 53 run function rlk:room/prop/f_flower
return 3
