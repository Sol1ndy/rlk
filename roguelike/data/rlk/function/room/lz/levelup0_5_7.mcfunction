# 구역 건설 (levelup0_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 43 200 3 44 200 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 46 200 9 48 200 10 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 204 15 40 207 15 minecraft:calcite
execute if score #zs room matches 2 run fill 40 206 11 40 207 15 minecraft:calcite
execute if score #zs room matches 2 run fill 59 209 7 59 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 11 59 210 11 minecraft:prismarine
execute if score #zs room matches 2 run fill 59 210 14 59 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 202 0 48 204 0 minecraft:calcite
execute if score #zs room matches 2 run fill 41 208 0 42 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill 56 203 0 58 205 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 42 210 19 44 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 55 201 7 58 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 10 55 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 10 58 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 14 56 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 10 57 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 10 57 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 11 58 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 11 58 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 12 56 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 12 56 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 14 57 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 14 57 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 18 58 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 18 58 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 12 57 202 13 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 12 57 203 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 13 58 202 17 minecraft:dirt
execute if score #zs room matches 2 run fill 58 203 13 58 203 17 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:calcite
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 43 201 1 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 2 positioned 54 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 49 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 46 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 47 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 57 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 42 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 45 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 55 202 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 44 207 8 minecraft:short_grass keep
return 3
