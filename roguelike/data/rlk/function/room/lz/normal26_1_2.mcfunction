# 구역 건설 (normal26_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 3 200 -14 4 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 205 -19 0 205 -18 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -7 0 204 -5 minecraft:stone
execute if score #zs room matches 2 run fill 0 205 -20 0 206 -16 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -7 0 202 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 -15 0 210 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 209 -16 19 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -18 19 206 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -3 19 210 -2 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -19 19 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 203 -8 19 204 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 3 202 -20 7 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill 6 204 -20 6 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 14 203 -20 16 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 -20 5 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 207 -20 16 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 203 -1 6 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill 15 202 -1 17 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 207 -1 19 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 209 -1 12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 -1 13 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 11 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -18 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -18 17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -17 10 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -17 18 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -15 14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -15 16 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -14 18 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -8 18 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -19 15 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -19 15 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -18 16 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -18 16 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -15 15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 -15 15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -12 18 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -12 18 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 17 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -11 17 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 5 206 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 5 207 -19 5 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -19 10 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill 6 207 -19 10 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned 13 202 -15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 17 202 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 14 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 10 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 2 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 8 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 16 203 -9 run function rlk:room/prop/f_moss
return 3
