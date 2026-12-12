# 구역 건설 (normal7_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 11 8 200 12 minecraft:calcite
execute if score #zs room matches 2 run fill 15 200 16 18 200 17 minecraft:gravel
execute if score #zs room matches 2 run fill 3 200 5 7 200 7 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 6 0 210 11 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 203 16 0 205 17 minecraft:diorite
execute if score #zs room matches 2 run fill 0 203 12 0 203 13 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 0 19 203 2 minecraft:diorite
execute if score #zs room matches 2 run fill 19 210 14 19 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 6 19 206 6 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 209 3 19 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 1 19 204 2 minecraft:diorite
execute if score #zs room matches 2 run fill 19 210 6 19 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 208 0 10 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 210 0 16 210 0 minecraft:diorite
execute if score #zs room matches 2 run fill 6 205 0 7 205 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 204 19 9 204 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 5 210 19 10 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill 12 204 19 13 206 19 minecraft:diorite
execute if score #zs room matches 2 run fill 7 209 19 9 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 208 19 13 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 1 3 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 3 2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 1 2 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 1 2 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 2 1 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 2 1 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 1 1 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 1 1 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 8 18 207 9 minecraft:calcite
execute if score #zs room matches 2 run fill 17 208 8 18 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 17 207 11 minecraft:calcite
execute if score #zs room matches 2 run fill 17 208 10 17 208 11 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 10 18 207 11 minecraft:diorite
execute if score #zs room matches 2 run fill 18 208 10 18 208 11 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 11 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 15 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 203 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 17 209 9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 10 minecraft:short_grass keep
return 3
