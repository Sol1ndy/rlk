# 구역 건설 (normal4_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -44 200 1 -43 200 3 minecraft:gravel
execute if score #zs room matches 2 run fill -52 200 3 -48 200 5 minecraft:calcite
execute if score #zs room matches 2 run fill -51 200 14 -50 200 16 minecraft:gravel
execute if score #zs room matches 2 run fill -45 200 7 -42 200 10 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 11 -60 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 11 -60 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 208 15 -60 209 16 minecraft:diorite
execute if score #zs room matches 2 run fill -60 210 11 -60 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 0 -41 210 2 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 5 -41 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 205 9 -41 206 13 minecraft:calcite
execute if score #zs room matches 2 run fill -41 205 5 -41 205 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -55 210 0 -53 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -47 201 0 -46 201 0 minecraft:calcite
execute if score #zs room matches 2 run fill -45 204 0 -45 205 0 minecraft:prismarine
execute if score #zs room matches 2 run fill -48 206 0 -47 208 0 minecraft:diorite
execute if score #zs room matches 2 run fill -51 209 19 -51 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -59 207 19 -57 209 19 minecraft:calcite
execute if score #zs room matches 2 run fill -47 201 19 -45 202 19 minecraft:calcite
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
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:calcite
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:diorite
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:podzol
execute if score #zs room matches 2 run fill -56 199 7 -55 199 9 minecraft:clay
execute if score #zs room matches 2 run fill -56 200 7 -55 200 9 minecraft:water
execute if score #zs room matches 2 run fill -57 199 8 -57 199 9 minecraft:clay
execute if score #zs room matches 2 run fill -57 200 8 -57 200 9 minecraft:water
execute if score #zs room matches 2 run fill -57 200 6 -55 200 6 minecraft:sand
execute if score #zs room matches 2 run fill -58 200 7 -58 200 8 minecraft:sand
execute if score #zs room matches 2 run fill -55 200 10 -55 200 10 minecraft:sand
execute if score #zs room matches 2 positioned -59 201 3 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -59 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -56 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -43 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -52 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -42 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -53 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -50 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -59 208 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -59 208 11 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -59 208 12 minecraft:birch_leaves[persistent=true] keep
return 3
