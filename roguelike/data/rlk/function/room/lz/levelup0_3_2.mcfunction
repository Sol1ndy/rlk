# 구역 건설 (levelup0_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 -11 46 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 41 200 -16 45 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 209 -4 40 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 -16 40 209 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 205 -11 40 205 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 -8 40 203 -7 minecraft:stone
execute if score #zs room matches 2 run fill 40 210 -6 40 210 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 208 -19 59 210 -14 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -6 59 210 -6 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 201 -6 59 210 -6 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 210 -17 59 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 201 -20 50 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 45 201 -20 45 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 43 201 -20 43 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 43 210 -20 46 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 46 205 -1 48 207 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -1 59 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 201 -1 40 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 41 209 -1 42 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 203 -1 53 203 -1 minecraft:stone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 56 201 -19 58 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -18 55 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -17 56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 -15 54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -14 55 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -7 56 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -6 58 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -17 58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -17 58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -16 56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 -16 56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -14 56 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -14 56 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -13 58 202 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 -13 58 203 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 -17 54 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 58 204 -10 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 41 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 47 201 -9 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 51 201 -11 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 41 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 45 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 51 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 48 201 -17 run function rlk:room/prop/f_tree_a
return 3
