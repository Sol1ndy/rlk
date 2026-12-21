# 구역 건설 (normal15_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 207 -3 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -10 -20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -13 -20 205 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -5 -20 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -14 -1 201 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -9 -1 210 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 -4 -1 204 -2 minecraft:stone
execute if score #zs room matches 2 run fill -1 202 -20 -1 202 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -13 -1 210 -13 minecraft:oak_log
execute if score #zs room matches 2 run fill -5 208 -20 -2 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -12 201 -20 -11 204 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 209 -20 -6 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -9 205 -20 -8 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 203 -20 -10 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 201 -1 -10 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -5 209 -1 -1 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -6 201 -1 -6 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -6 209 -1 -1 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 209 -1 -2 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -3 -18 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 -17 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -5 201 -9 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -18 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -6 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -19 202 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -9 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -18 201 -14 run function rlk:room/prop/f_grass
return 3
