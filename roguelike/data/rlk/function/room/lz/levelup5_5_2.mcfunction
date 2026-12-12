# 구역 건설 (levelup5_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -45 200 -15 -43 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 204 -8 -60 204 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 202 -5 -60 205 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 -12 -60 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 209 -16 -60 210 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 209 -4 -41 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 -10 -41 210 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 210 -14 -41 210 -12 minecraft:stone
execute if score #zs room matches 2 run fill -41 208 -17 -41 210 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 202 -10 -41 203 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -58 201 -20 -53 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -52 201 -20 -52 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -46 203 -20 -46 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -53 210 -20 -53 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -56 209 -20 -53 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -45 205 -1 -42 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill -60 201 -1 -60 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -56 209 -1 -54 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -45 208 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -19 -58 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 -19 -50 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -18 -59 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 -18 -49 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -16 -58 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 -16 -50 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -15 -51 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -14 -55 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -10 -58 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -9 -59 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -6 -57 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -4 -59 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -3 -58 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -19 -57 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 -19 -57 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -52 201 -19 -51 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -52 202 -19 -51 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -18 -51 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -51 202 -18 -51 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -17 -58 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 -17 -58 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 -17 -50 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -50 202 -17 -50 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -16 -52 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -54 202 -16 -52 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -15 -55 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -15 -55 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -7 -59 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -7 -59 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -6 -58 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 -6 -58 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -18 -52 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -56 203 -18 -52 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -16 -55 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -56 203 -16 -55 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -19 -53 207 -19 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 -19 -53 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 -17 -47 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -48 208 -17 -47 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -42 201 -11 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -54 201 -4 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -54 201 -7 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -58 203 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -57 201 -7 run function rlk:room/prop/f_grass
return 3
