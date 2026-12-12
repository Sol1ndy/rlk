# 구역 건설 (normal0_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 12 200 -55 16 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 -49 8 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -59 0 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -55 0 206 -50 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -58 0 207 -55 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -44 0 209 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 206 -47 19 207 -45 minecraft:stone
execute if score #zs room matches 2 run fill 19 203 -44 19 205 -44 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 208 -48 19 209 -43 minecraft:stone
execute if score #zs room matches 2 run fill 19 210 -56 19 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 -60 19 209 -58 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -55 19 204 -52 minecraft:stone
execute if score #zs room matches 2 run fill 4 209 -60 9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -60 3 208 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 201 -60 10 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill 8 205 -60 9 205 -60 minecraft:stone
execute if score #zs room matches 2 run fill 5 209 -60 5 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 201 -60 13 201 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 209 -41 13 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 209 -41 15 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill 14 204 -41 17 207 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 207 -41 18 207 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 4 210 -41 9 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -45 14 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -44 7 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -44 15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -42 6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -44 13 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 -44 13 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -42 7 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -42 7 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -59 13 206 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 12 207 -59 13 207 -59 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -59 11 206 -59 minecraft:stone
execute if score #zs room matches 2 run fill 10 207 -59 11 207 -59 minecraft:podzol
execute if score #zs room matches 2 positioned 13 201 -56 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 6 201 -56 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 3 201 -59 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 15 201 -45 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 12 201 -46 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 4 201 -50 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 6 201 -53 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 1 201 -50 run function rlk:room/prop/f_flower
return 3
