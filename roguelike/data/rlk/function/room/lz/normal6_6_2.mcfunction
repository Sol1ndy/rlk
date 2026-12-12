# 구역 건설 (normal6_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 48 200 -9 52 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 200 -15 55 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 208 -17 59 208 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 204 -4 59 207 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 203 -13 59 205 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 207 -13 59 207 -13 minecraft:stone
execute if score #zs room matches 2 run fill 51 209 -20 56 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 201 -20 56 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 42 207 -20 43 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 45 207 -20 45 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 42 201 -20 42 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 55 205 -20 56 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 46 204 -1 48 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 53 201 -1 53 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 56 201 -1 56 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 51 205 -1 56 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 46 201 -1 46 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 57 201 -12 58 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -11 56 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -9 55 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -5 54 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -4 56 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -9 56 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -9 56 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -11 58 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill 57 208 -11 58 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned 42 201 -3 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 42 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 55 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 48 201 -3 run function rlk:room/prop/f_grass
return 3
