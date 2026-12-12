# 구역 건설 (levelup6_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -1 -42 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -19 -42 209 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 201 -17 -51 201 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -57 201 -9 -55 201 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 204 -10 -60 205 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -60 207 -16 -60 209 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 211 -11 -60 211 -7 minecraft:stone
execute if score #zs room matches 2 run fill -60 201 -8 -60 211 -8 minecraft:oak_log
execute if score #zs room matches 2 run fill -60 211 -4 -60 211 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 211 -15 -60 211 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 203 -3 -41 205 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 201 -20 -41 211 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 201 -12 -41 211 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 210 -7 -41 211 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -15 -41 210 -14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -57 201 -20 -57 211 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -46 204 -20 -42 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -46 201 -20 -46 211 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -59 204 -20 -54 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill -60 207 -1 -57 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -52 203 -1 -51 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 201 -1 -52 202 -1 minecraft:stone
execute if score #zs room matches 2 run fill -51 210 -1 -47 211 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 202 -1 -58 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -44 211 -1 -42 211 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 211 -20 -60 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 211 -20 -41 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -20 -42 211 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -1 -42 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -19 -42 211 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -45 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -46 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -13 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -8 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -2 -50 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -19 -42 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -17 -44 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -45 202 -14 -45 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -14 -43 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -14 -43 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -13 -42 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -42 202 -13 -42 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 202 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -43 203 -17 -42 203 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -14 -42 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -42 203 -14 -42 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 -2 -46 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -48 208 -2 -46 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 -2 -49 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -49 208 -2 -49 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -52 202 -2 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -55 202 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -50 202 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -59 202 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -45 202 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -59 202 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -51 202 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -46 202 -5 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 3 positioned -46 202 -6 run function rlk:room/prop/f_moss
return 3
