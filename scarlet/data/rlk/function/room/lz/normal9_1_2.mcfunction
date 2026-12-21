# 구역 건설 (normal9_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 17 200 -14 18 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 3 200 -14 4 200 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 200 -15 11 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 202 -15 0 205 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 208 -19 0 210 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 -12 0 205 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 206 -20 19 209 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 -2 19 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 -10 19 209 -6 minecraft:stone
execute if score #zs room matches 2 run fill 7 210 -20 12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 17 202 -20 18 202 -20 minecraft:stone
execute if score #zs room matches 2 run fill 7 202 -20 11 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 8 203 -20 11 203 -20 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 -1 6 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 2 207 -1 6 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 11 203 -1 12 206 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -5 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -4 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -3 17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 9 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 9 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -6 2 205 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 206 -6 2 206 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -7 2 205 -7 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -7 2 206 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 2 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -4 2 206 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 13 202 -3 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 3 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 8 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 7 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 6 203 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 6 201 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 10 201 -16 run function rlk:room/prop/f_moss
return 3
