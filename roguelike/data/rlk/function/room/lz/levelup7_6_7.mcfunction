# 구역 건설 (levelup7_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 49 200 54 52 200 57 minecraft:gravel
execute if score #zs room matches 2 run fill 40 201 45 40 202 50 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 53 40 201 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 206 42 40 207 47 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 40 210 55 40 210 56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 47 59 201 52 minecraft:calcite
execute if score #zs room matches 2 run fill 59 210 43 59 210 45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 203 47 59 205 48 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 59 205 41 59 208 44 minecraft:calcite
execute if score #zs room matches 2 run fill 59 201 40 59 204 45 minecraft:prismarine
execute if score #zs room matches 2 run fill 45 206 40 50 208 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 50 205 40 52 207 40 minecraft:calcite
execute if score #zs room matches 2 run fill 50 209 40 54 209 40 minecraft:calcite
execute if score #zs room matches 2 run fill 41 210 59 42 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 56 201 59 56 202 59 minecraft:diorite
execute if score #zs room matches 2 run fill 42 210 59 44 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 210 59 44 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 209 59 50 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 210 59 55 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:dirt
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:podzol
execute if score #zs room matches 2 run fill 44 199 41 52 199 42 minecraft:clay
execute if score #zs room matches 2 run fill 44 200 41 52 200 42 minecraft:water
execute if score #zs room matches 2 run fill 44 199 43 51 199 43 minecraft:clay
execute if score #zs room matches 2 run fill 44 200 43 51 200 43 minecraft:water
execute if score #zs room matches 2 run fill 46 199 44 51 199 44 minecraft:clay
execute if score #zs room matches 2 run fill 46 200 44 51 200 44 minecraft:water
execute if score #zs room matches 2 run fill 46 199 45 50 199 45 minecraft:clay
execute if score #zs room matches 2 run fill 46 200 45 50 200 45 minecraft:water
execute if score #zs room matches 2 run fill 43 200 41 43 200 43 minecraft:sand
execute if score #zs room matches 2 run fill 53 200 41 53 200 41 minecraft:sand
execute if score #zs room matches 2 run setblock 46 200 41 minecraft:seagrass
execute if score #zs room matches 2 run setblock 46 200 43 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock 47 200 42 minecraft:seagrass
execute if score #zs room matches 2 run setblock 47 200 43 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock 47 200 44 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 positioned 53 202 45 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 41 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 41 201 47 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 55 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 41 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 41 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 41 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 48 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 47 201 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 46 201 57 run function rlk:room/prop/fo_white
return 3
