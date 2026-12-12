# 구역 건설 (normal18_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 6 -2 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 205 4 -20 208 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 2 -20 210 2 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 12 -20 201 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 6 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 1 -1 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 3 -1 205 3 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 11 -1 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 14 -1 210 14 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 203 0 -1 206 4 minecraft:stone
execute if score #zs room matches 2 run fill -15 201 0 -15 201 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 201 0 -9 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -19 209 0 -19 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 202 19 -2 205 19 minecraft:stone
execute if score #zs room matches 2 run fill -18 210 19 -16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -2 206 19 -2 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 205 19 -9 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -10 207 19 -8 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 207 19 -10 208 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -3 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -7 201 2 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -13 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -7 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -11 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -16 201 10 run function rlk:room/prop/f_tree_a
return 3
