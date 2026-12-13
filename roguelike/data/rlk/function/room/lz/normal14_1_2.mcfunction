# 구역 건설 (normal14_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -13 14 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 12 200 -4 15 200 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 200 -10 14 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 10 200 -14 14 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 201 -14 0 210 -14 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 207 -10 0 209 -7 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -10 0 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -7 19 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -12 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -12 19 210 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 209 -20 7 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 -20 8 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 3 201 -20 3 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 11 203 -20 14 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 209 -20 5 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill 6 203 -20 7 203 -20 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 -1 5 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -1 3 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 204 -1 8 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill 9 208 -1 14 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 18 206 -1 18 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 18 209 -1 19 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -4 18 205 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 206 -4 18 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -7 18 205 -5 minecraft:stone
execute if score #zs room matches 2 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 2 positioned 11 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 6 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 5 201 -13 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 3 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 8 201 -12 run function rlk:room/prop/f_flower
return 3
