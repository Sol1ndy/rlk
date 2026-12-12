# 구역 건설 (normal19_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -59 -7 200 -58 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -12 200 -55 -8 200 -54 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 200 -55 -7 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -8 200 -58 -5 200 -55 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -59 -20 210 -55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -48 -20 208 -44 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -52 -20 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -56 -1 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -54 -1 210 -52 minecraft:stone
execute if score #zs room matches 2 run fill -1 205 -59 -1 205 -58 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 -59 -1 210 -54 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -56 -1 204 -56 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 -58 -1 203 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 201 -60 -14 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -2 205 -60 -1 208 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 201 -60 -20 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -7 201 -60 -7 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -6 209 -60 -1 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -10 210 -41 -6 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill -13 208 -41 -10 209 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -13 206 -41 -10 206 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -8 207 -41 -5 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -45 -6 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -44 -15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -44 -6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -43 -5 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -44 -7 201 -44 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -44 -7 202 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -43 -10 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -43 -10 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -43 -7 207 -43 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -9 208 -43 -7 208 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -42 -7 207 -42 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 -42 -7 208 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -4 201 -45 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -13 203 -42 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -5 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -14 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -11 201 -48 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -15 201 -51 run function rlk:room/prop/f_grass
return 3
