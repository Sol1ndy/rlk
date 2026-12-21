# 구역 건설 (boss0_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 7 -5 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 200 11 -2 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -9 200 9 -5 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 7 -20 210 7 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 206 12 -20 206 15 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 9 -20 210 9 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 205 6 -20 205 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 5 -20 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 13 -20 210 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 203 9 -1 205 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 1 -1 209 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 2 -1 210 2 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 7 -1 210 7 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 18 -1 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 16 -1 210 16 minecraft:oak_log
execute if score #zs room matches 2 run fill -18 203 0 -17 204 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -11 210 0 -10 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 201 0 -12 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -13 207 19 -9 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 201 19 -13 204 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -18 210 19 -17 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 19 -18 206 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -15 201 11 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 12 -16 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -17 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 14 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 14 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 15 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 15 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 16 -17 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 16 -17 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -9 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 16 -9 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 7 -16 205 8 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 206 7 -16 206 8 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 14 -18 206 17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -18 207 14 -18 207 17 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 13 -18 206 13 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 13 -18 207 13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 14 -19 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 14 -19 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 18 -18 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -18 207 18 -18 207 18 minecraft:podzol
execute if score #zs room matches 2 positioned -12 202 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -16 202 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -16 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 203 16 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -3 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -13 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -13 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -11 203 16 run function rlk:room/prop/f_grass
return 3
