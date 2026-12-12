# 구역 건설 (normal3_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 54 200 52 58 200 54 minecraft:moss_block
execute if score #zs room matches 2 run fill 57 200 49 58 200 51 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 200 51 57 200 52 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 204 56 40 204 56 minecraft:diorite
execute if score #zs room matches 2 run fill 40 210 41 40 210 42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 42 40 210 47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 50 40 210 51 minecraft:calcite
execute if score #zs room matches 2 run fill 40 204 43 40 206 48 minecraft:diorite
execute if score #zs room matches 2 run fill 59 210 49 59 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 42 59 202 47 minecraft:calcite
execute if score #zs room matches 2 run fill 59 209 44 59 210 45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 45 59 202 46 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 207 46 59 208 47 minecraft:prismarine
execute if score #zs room matches 2 run fill 51 201 40 54 204 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 46 206 40 46 206 40 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 44 202 40 48 205 40 minecraft:calcite
execute if score #zs room matches 2 run fill 57 207 59 58 208 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 209 59 54 210 59 minecraft:prismarine
execute if score #zs room matches 2 run fill 45 209 59 45 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 210 59 47 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 43 201 41 43 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 46 45 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 47 45 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 51 44 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 41 42 201 42 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 41 42 202 42 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 43 42 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 43 42 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 46 43 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 46 43 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 47 44 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 44 202 47 44 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 48 41 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 48 41 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 49 43 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 49 43 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 43 41 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill 41 203 43 41 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 46 42 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 42 203 46 42 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 47 43 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 43 203 47 43 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:diorite
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:podzol
execute if score #zs room matches 2 run fill 55 199 49 56 199 51 minecraft:clay
execute if score #zs room matches 2 run fill 55 200 49 56 200 51 minecraft:water
execute if score #zs room matches 2 run fill 41 199 52 45 199 53 minecraft:clay
execute if score #zs room matches 2 run fill 41 200 52 45 200 53 minecraft:water
execute if score #zs room matches 2 run fill 55 200 48 55 200 48 minecraft:sand
execute if score #zs room matches 2 run fill 57 200 48 57 200 52 minecraft:sand
execute if score #zs room matches 2 run fill 41 200 54 45 200 54 minecraft:sand
execute if score #zs room matches 2 run setblock 43 200 52 minecraft:seagrass
execute if score #zs room matches 2 run setblock 44 200 53 minecraft:seagrass
execute if score #zs room matches 2 positioned 43 202 45 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 56 201 45 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 50 201 55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 55 201 55 run function rlk:room/prop/fo_bench
execute if score #zs room matches 2 positioned 51 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 41 204 45 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 58 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 51 201 42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 45 201 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 50 201 55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 47 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 48 201 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 43 202 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 42 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 51 209 57 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 51 209 58 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 52 209 57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 52 209 58 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 53 209 58 minecraft:birch_leaves[persistent=true] keep
return 3
