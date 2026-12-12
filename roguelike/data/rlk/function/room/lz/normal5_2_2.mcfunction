# 구역 건설 (normal5_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 -4 16 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 -15 9 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 9 200 -12 13 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 203 -10 0 203 -10 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 -19 0 210 -14 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -16 0 204 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -4 0 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -19 19 210 -19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -4 19 210 -4 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 210 -19 19 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -12 19 210 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 -14 19 203 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 4 202 -20 9 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 2 205 -20 5 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 -20 19 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 209 -1 9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 206 -1 6 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 5 208 -1 5 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 210 -1 3 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 203 -1 12 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 210 -1 16 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:podzol
execute if score #zs room matches 2 positioned 6 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 17 203 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 7 201 -14 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 10 201 -11 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 11 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 -4 run function rlk:room/prop/f_flower
return 3
