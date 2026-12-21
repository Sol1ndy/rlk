# 구역 건설 (root5_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 20 -2 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 39 -2 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 26 -6 200 28 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -14 200 31 -11 200 33 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 200 29 -6 200 30 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 202 34 -20 202 37 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 21 -20 204 21 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 21 -20 204 23 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 26 -1 205 28 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 26 -1 206 28 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 210 27 -1 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 31 -1 206 35 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 208 20 -1 208 23 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 201 20 -14 204 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 207 20 -9 208 20 minecraft:stone
execute if score #zs room matches 2 run fill -3 209 20 -3 210 20 minecraft:stone
execute if score #zs room matches 2 run fill -11 207 20 -11 207 20 minecraft:stone
execute if score #zs room matches 2 run fill -10 205 39 -7 205 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 205 39 -13 205 39 minecraft:stone
execute if score #zs room matches 2 run fill -5 201 39 -3 204 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 201 39 -6 202 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 39 -16 208 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 2 run fill -4 201 21 -3 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 22 -2 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 23 -4 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 26 -5 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 26 -3 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 27 -2 201 30 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 23 -2 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 23 -2 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 26 -2 201 26 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 26 -2 202 26 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 38 -12 206 38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 207 38 -12 207 38 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 37 -12 206 37 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 37 -12 207 37 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 38 -13 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 38 -13 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -7 201 35 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -10 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -11 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 202 22 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -3 202 21 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -16 201 22 run function rlk:room/prop/f_grass
return 3
