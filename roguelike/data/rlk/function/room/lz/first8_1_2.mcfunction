# 구역 건설 (first8_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -12 -10 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 -5 -18 200 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -16 -20 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 -14 -20 209 -14 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -16 -20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -9 -20 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -14 -1 207 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -8 -1 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -13 -1 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -19 -1 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -2 -1 201 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 201 -20 -4 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -20 -19 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -14 208 -20 -9 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 209 -20 -3 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 209 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 204 -1 -3 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 210 -1 -10 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 208 -1 -3 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -7 202 -1 -2 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 201 -1 -11 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -15 201 -1 -15 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -13 -15 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -12 -15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -15 -18 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -15 -18 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -13 -17 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -12 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -12 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -11 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -11 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -15 -19 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -15 -19 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -13 -18 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -13 -18 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -12 -17 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -17 203 -12 -17 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 206 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 207 -7 -16 207 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -3 -5 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -8 207 -3 -5 207 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -17 203 -13 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -14 201 -15 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -6 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -13 201 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -13 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -12 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 201 -19 run function rlk:room/prop/f_flower
return 3
