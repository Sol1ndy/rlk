# 구역 건설 (normal13_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -46 -15 200 -45 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -9 200 -57 -6 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 207 -45 -20 208 -43 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -45 -20 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -46 -20 210 -46 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -53 -1 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -55 -1 205 -51 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -59 -1 206 -57 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -45 -1 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 210 -60 -9 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -9 201 -60 -5 201 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 210 -60 -11 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 209 -60 -12 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 201 -60 -4 201 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 208 -60 -12 210 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 209 -41 -8 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 208 -41 -4 210 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 203 -41 -8 204 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 203 -41 -7 203 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 205 -41 -11 208 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -9 205 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 206 -59 -9 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -13 205 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 206 -58 -13 206 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -59 -13 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -14 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -58 -9 205 -58 minecraft:stone
execute if score #zs room matches 2 run fill -12 206 -58 -9 206 -58 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 -55 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -5 201 -57 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -10 201 -57 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -18 202 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -51 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -16 201 -43 run function rlk:room/prop/f_flower
return 3
