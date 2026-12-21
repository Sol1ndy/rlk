# 구역 건설 (levelup4_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 52 54 200 54 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 48 200 46 51 200 48 minecraft:calcite
execute if score #zs room matches 2 run fill 43 200 41 47 200 43 minecraft:gravel
execute if score #zs room matches 2 run fill 40 203 51 40 206 54 minecraft:prismarine
execute if score #zs room matches 2 run fill 40 210 40 40 210 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 47 40 210 52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 46 59 209 49 minecraft:diorite
execute if score #zs room matches 2 run fill 59 210 43 59 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 205 41 59 207 41 minecraft:diorite
execute if score #zs room matches 2 run fill 44 202 40 49 203 40 minecraft:diorite
execute if score #zs room matches 2 run fill 47 209 40 50 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 201 40 59 203 40 minecraft:calcite
execute if score #zs room matches 2 run fill 58 209 40 59 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 201 59 54 203 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 59 42 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 209 59 58 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 203 59 54 205 59 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 41 201 52 42 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 54 44 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 56 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 55 54 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 55 57 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 58 44 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 58 54 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 54 42 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 54 42 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 55 43 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 55 43 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 56 199 44 58 199 46 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 44 58 200 46 minecraft:water
execute if score #zs room matches 2 run fill 58 199 47 58 199 58 minecraft:clay
execute if score #zs room matches 2 run fill 58 200 47 58 200 58 minecraft:water
execute if score #zs room matches 2 run fill 57 199 56 57 199 58 minecraft:clay
execute if score #zs room matches 2 run fill 57 200 56 57 200 58 minecraft:water
execute if score #zs room matches 2 run fill 56 200 43 58 200 43 minecraft:sand
execute if score #zs room matches 2 run fill 55 200 46 55 200 46 minecraft:sand
execute if score #zs room matches 2 run fill 57 200 54 57 200 54 minecraft:sand
execute if score #zs room matches 2 run setblock 58 200 52 minecraft:seagrass
execute if score #zs room matches 2 run setblock 58 200 57 minecraft:seagrass
execute if score #zs room matches 2 positioned 50 202 58 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 43 201 46 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned 46 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 52 201 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 46 201 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 53 201 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 43 201 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 45 201 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 53 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 45 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 48 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 53 201 49 run function rlk:room/prop/p_grass
return 3
