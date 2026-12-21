# 구역 건설 (levelup0_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 41 200 13 44 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 47 200 5 48 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 201 10 40 202 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 15 40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 205 10 40 208 15 minecraft:andesite
execute if score #zs room matches 2 run fill 59 209 16 59 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 0 59 203 1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 208 2 59 209 3 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 2 59 210 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 209 0 57 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 205 0 54 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 0 42 201 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 56 210 0 56 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill 54 203 0 58 204 0 minecraft:granite
execute if score #zs room matches 2 run fill 56 209 19 57 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 42 207 19 43 209 19 minecraft:granite
execute if score #zs room matches 2 run fill 40 210 19 42 210 19 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:stone
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 13 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 55 202 7 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 41 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 54 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 55 201 17 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 57 204 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 42 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 51 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 43 207 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 43 207 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 43 201 3 run function rlk:room/prop/p_oak
execute if score #zs room matches 3 positioned 42 201 3 run function rlk:room/prop/p_wildflower
return 3
