# 구역 건설 (normal18_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 1 10 200 2 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 11 11 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 200 6 10 200 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 1 0 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 2 0 201 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 209 9 0 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 13 19 210 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 3 19 210 3 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 204 0 19 205 0 minecraft:stone
execute if score #zs room matches 2 run fill 19 203 0 19 204 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 203 0 16 206 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 5 209 0 6 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 8 207 0 11 207 0 minecraft:stone
execute if score #zs room matches 2 run fill 3 206 0 4 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 210 0 10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 19 0 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 209 19 3 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 15 206 19 16 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 206 19 15 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 209 19 11 210 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 15 201 5 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 7 18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 14 17 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 3 8 205 4 minecraft:stone
execute if score #zs room matches 2 run fill 7 206 3 8 206 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 17 12 206 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 12 207 17 12 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 17 11 206 18 minecraft:stone
execute if score #zs room matches 2 run fill 10 207 17 11 207 18 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 16 201 10 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 3 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 16 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 4 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 4 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 17 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 11 201 12 run function rlk:room/prop/f_petal
return 3
