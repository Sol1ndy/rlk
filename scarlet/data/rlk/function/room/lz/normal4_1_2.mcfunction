# 구역 건설 (normal4_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 17 -6 200 18 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 202 11 -20 203 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 209 11 -20 210 16 minecraft:stone
execute if score #zs room matches 2 run fill -20 204 2 -20 205 7 minecraft:stone
execute if score #zs room matches 2 run fill -20 208 2 -20 210 7 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 16 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 10 -1 203 12 minecraft:stone
execute if score #zs room matches 2 run fill -1 207 4 -1 210 6 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 1 -1 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 6 -1 207 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 14 -1 210 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 205 0 -9 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 201 0 -15 201 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -11 210 0 -7 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 203 0 -6 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 209 0 -17 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 210 0 -12 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -9 208 19 -7 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 209 19 -10 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -5 201 19 -5 201 19 minecraft:stone
execute if score #zs room matches 2 run fill -12 208 19 -7 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -8 201 1 -7 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 2 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 3 -6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 3 -2 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 4 -8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 4 -3 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 12 -3 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 1 -2 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 1 -2 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 3 -3 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 3 -3 202 3 minecraft:podzol
execute if score #zs room matches 2 positioned -6 201 15 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -11 201 3 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -12 201 16 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -17 201 2 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -3 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -17 201 17 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -13 201 5 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -12 201 14 run function rlk:room/prop/f_flower
return 3
