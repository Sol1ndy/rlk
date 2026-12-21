# 구역 건설 (levelup0_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 28 200 -7 32 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 206 -4 20 209 -4 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 -9 20 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 -9 20 204 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -10 20 210 -10 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 202 -11 39 203 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 -11 39 210 -8 minecraft:stone
execute if score #zs room matches 2 run fill 39 210 -9 39 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 206 -16 39 206 -14 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -8 39 204 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 203 -20 39 203 -19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 205 -20 36 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 23 201 -20 23 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 24 204 -20 25 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 37 205 -20 37 206 -20 minecraft:stone
execute if score #zs room matches 2 run fill 30 209 -20 34 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 207 -1 39 209 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 29 207 -1 33 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 201 -1 24 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 209 -1 29 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 205 -1 31 207 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -19 33 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 2 positioned 34 201 -19 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 28 202 -16 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned 36 201 -3 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned 38 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 37 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 28 202 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 32 201 -6 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 32 201 -13 run function rlk:room/prop/f_flower
return 3
