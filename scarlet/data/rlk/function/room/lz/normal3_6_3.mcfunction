# 구역 건설 (normal3_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 27 200 53 31 200 55 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 29 200 50 33 200 53 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 31 200 50 33 200 51 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 27 200 44 28 200 46 minecraft:gravel
execute if score #zs room matches 2 run fill 20 209 41 20 210 45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 56 20 201 57 minecraft:granite
execute if score #zs room matches 2 run fill 20 201 56 20 202 56 minecraft:andesite
execute if score #zs room matches 2 run fill 20 208 47 20 210 50 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 203 40 20 205 43 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 54 20 203 58 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 207 43 39 210 44 minecraft:granite
execute if score #zs room matches 2 run fill 28 206 40 33 208 40 minecraft:granite
execute if score #zs room matches 2 run fill 20 209 40 20 209 40 minecraft:tuff
execute if score #zs room matches 2 run fill 23 210 40 27 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 40 23 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 30 210 59 32 210 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 36 209 59 36 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 208 59 33 210 59 minecraft:andesite
execute if score #zs room matches 2 run fill 24 210 59 27 210 59 minecraft:andesite
execute if score #zs room matches 2 run fill 28 202 59 29 205 59 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 23 201 41 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 2 positioned 37 201 49 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 24 201 55 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 22 201 55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 21 201 57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 27 201 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 24 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 36 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 23 201 57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 36 201 43 run function rlk:room/prop/p_birch
execute if score #zs room matches 3 positioned 34 201 41 run function rlk:room/prop/p_grass
return 3
