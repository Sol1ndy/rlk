# 구역 건설 (normal8_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -15 -13 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -7 200 -5 -4 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -19 200 -10 -17 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -11 200 -5 -10 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -20 -20 204 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -4 -20 210 -4 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 205 -15 -20 208 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -17 -1 210 -17 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -2 -1 210 -2 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -12 -1 210 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 -3 -1 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 202 -20 -9 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -13 210 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 202 -20 -2 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 207 -20 -10 208 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 209 -20 -16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 201 -1 -4 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -16 203 -1 -14 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 208 -1 -20 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -18 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -17 -16 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -12 -18 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -17 -18 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -17 -18 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -16 -17 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -16 -17 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 207 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 208 -7 -16 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -3 -13 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -15 208 -3 -13 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 -12 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -11 201 -11 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -18 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -11 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -2 201 -5 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -9 201 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -10 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -7 201 -3 run function rlk:room/prop/f_flower
return 3
