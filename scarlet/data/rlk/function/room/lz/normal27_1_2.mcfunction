# 구역 건설 (normal27_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 -13 10 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 -13 11 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 14 200 -9 17 200 -6 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 207 -6 0 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 -17 0 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -15 0 207 -10 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -8 19 201 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -16 19 206 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 205 -4 19 207 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -4 19 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 205 -20 18 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 10 202 -20 13 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 210 -20 12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 -1 8 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 15 209 -1 18 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 16 208 -1 19 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -10 5 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -9 1 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -9 5 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 9 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -4 9 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 8 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -9 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -9 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -8 1 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -7 4 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -5 5 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -4 1 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 8 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 8 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 8 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -3 8 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -2 3 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -2 3 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 7 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 7 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 2 203 -7 3 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -5 1 202 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 -5 1 203 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -5 4 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 4 203 -5 4 203 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 5 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -4 5 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 6 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 6 203 -3 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 -14 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 13 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 15 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 7 203 -2 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 11 201 -19 run function rlk:room/prop/f_moss
return 3
