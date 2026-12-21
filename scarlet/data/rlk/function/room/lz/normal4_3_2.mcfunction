# 구역 건설 (normal4_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 13 -47 200 14 minecraft:moss_block
execute if score #zs room matches 2 run fill -46 200 8 -43 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -52 200 15 -49 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -53 200 2 -52 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 201 2 -60 210 2 minecraft:oak_log
execute if score #zs room matches 2 run fill -60 208 14 -60 208 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 206 18 -60 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 7 -60 210 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 207 11 -60 210 15 minecraft:stone
execute if score #zs room matches 2 run fill -41 209 13 -41 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 208 1 -41 209 2 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 210 10 -41 210 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 209 9 -41 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 205 0 -49 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -50 209 0 -49 210 0 minecraft:stone
execute if score #zs room matches 2 run fill -44 208 0 -43 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 209 0 -52 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 210 0 -55 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -59 206 0 -54 207 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -57 201 19 -57 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -51 205 19 -48 207 19 minecraft:stone
execute if score #zs room matches 2 run fill -44 206 19 -42 208 19 minecraft:stone
execute if score #zs room matches 2 run fill -55 209 19 -50 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -46 210 19 -42 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -58 201 10 -56 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 11 -55 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 14 -57 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 16 -42 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 17 -42 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 17 -42 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:stone
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:podzol
execute if score #zs room matches 2 positioned -56 201 6 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -56 201 9 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -48 201 14 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -57 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -49 201 14 run function rlk:room/prop/f_flower
return 3
