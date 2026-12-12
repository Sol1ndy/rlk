# 구역 건설 (levelup4_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 51 7 200 53 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 6 200 57 8 200 58 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 6 200 48 8 200 50 minecraft:gravel
execute if score #zs room matches 2 run fill 0 202 49 0 204 53 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 43 0 207 45 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 44 19 210 48 minecraft:granite
execute if score #zs room matches 2 run fill 19 201 51 19 202 56 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 59 19 206 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 41 19 203 45 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 210 40 19 210 41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 207 40 2 209 40 minecraft:andesite
execute if score #zs room matches 2 run fill 1 201 40 2 203 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 201 40 19 202 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 209 59 7 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 205 59 3 207 59 minecraft:andesite
execute if score #zs room matches 2 run fill 14 209 59 19 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 15 201 54 17 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 55 14 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 55 18 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 56 12 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 56 18 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 58 11 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 55 15 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 55 15 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 56 14 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 56 14 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 56 17 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 56 17 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 58 12 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 58 12 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 58 18 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 58 18 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 50 4 206 50 minecraft:andesite
execute if score #zs room matches 2 run fill 3 207 50 4 207 50 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 49 4 206 49 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 49 4 207 49 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 54 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 16 201 44 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned 7 201 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 50 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 1 201 58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 3 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 15 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 6 201 48 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 4 208 50 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 8 201 56 run function rlk:room/prop/p_birch
return 3
