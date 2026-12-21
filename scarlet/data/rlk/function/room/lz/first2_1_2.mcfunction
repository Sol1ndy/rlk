# 구역 건설 (first2_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 7 -5 200 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 200 3 -3 200 6 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -15 200 5 -13 200 7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 203 2 -20 204 3 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 10 -20 210 11 minecraft:stone
execute if score #zs room matches 2 run fill -20 202 0 -20 204 4 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 3 -20 206 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 207 0 -1 207 3 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 201 2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 4 -1 205 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 0 -1 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -8 209 0 -3 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 204 0 -17 206 0 minecraft:stone
execute if score #zs room matches 2 run fill -5 209 0 -1 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 203 0 -5 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 206 0 -8 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 210 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -3 203 19 -2 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 201 19 -18 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 12 -3 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 13 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 16 -9 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 17 -15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 17 -2 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 17 -6 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 17 -6 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 18 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 18 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 8 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -14 201 1 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned -8 201 9 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -10 201 4 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -7 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -12 201 13 run function rlk:room/prop/f_grass
return 3
