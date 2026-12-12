# 구역 건설 (levelup10_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 52 200 -16 53 200 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 200 -15 55 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 -18 40 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 204 -10 40 207 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 206 -5 40 208 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 -12 59 210 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 203 -13 59 204 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 -8 59 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 207 -4 59 208 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 201 -8 59 203 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill 45 201 -20 45 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 51 210 -20 56 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill 43 210 -20 46 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 57 201 -20 58 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 209 -20 43 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 44 206 -1 45 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 210 -1 52 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 210 -1 47 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 201 -1 47 201 -1 minecraft:stone
execute if score #zs room matches 2 run fill 52 202 -1 57 203 -1 minecraft:stone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:stone
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:podzol
execute if score #zs room matches 2 positioned 57 201 -6 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 41 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 52 201 -15 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 45 202 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 58 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 47 201 -2 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 50 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 54 201 -2 run function rlk:room/prop/f_flower
return 3
