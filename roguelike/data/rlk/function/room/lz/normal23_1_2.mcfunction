# 구역 건설 (normal23_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 2 -6 200 3 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 200 4 -12 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 6 -20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 13 -20 208 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 12 -20 202 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 9 -1 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 2 -1 210 5 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 12 -1 210 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 8 -1 205 11 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 0 -20 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -6 203 0 -1 205 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 207 0 -5 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 210 0 -16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 204 19 -4 204 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 205 19 -12 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 205 19 -3 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 210 19 -3 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 210 19 -12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -17 205 9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -18 206 8 -17 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 8 -19 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -19 206 8 -19 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 10 -17 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -18 206 10 -17 206 10 minecraft:podzol
execute if score #zs room matches 2 positioned -13 201 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -2 202 1 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -16 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -6 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -4 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -3 201 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -17 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 7 run function rlk:room/prop/f_flower
return 3
