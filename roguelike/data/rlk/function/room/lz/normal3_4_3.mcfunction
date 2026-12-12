# 구역 건설 (normal3_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 52 200 42 54 200 45 minecraft:moss_block
execute if score #zs room matches 2 run fill 46 200 49 50 200 51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 204 51 40 207 55 minecraft:granite
execute if score #zs room matches 2 run fill 40 204 41 40 206 43 minecraft:tuff
execute if score #zs room matches 2 run fill 40 203 53 40 205 57 minecraft:granite
execute if score #zs room matches 2 run fill 40 203 57 40 205 58 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 206 44 59 209 45 minecraft:granite
execute if score #zs room matches 2 run fill 59 209 44 59 210 48 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 209 42 59 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 205 44 59 206 48 minecraft:granite
execute if score #zs room matches 2 run fill 59 201 54 59 201 56 minecraft:cobblestone
execute if score #zs room matches 2 run fill 53 210 40 55 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 204 40 51 205 40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 47 210 40 52 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 204 40 44 207 40 minecraft:andesite
execute if score #zs room matches 2 run fill 41 208 40 41 208 40 minecraft:tuff
execute if score #zs room matches 2 run fill 56 210 59 57 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 210 59 53 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 202 59 51 204 59 minecraft:cobblestone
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
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:andesite
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:podzol
execute if score #zs room matches 2 positioned 56 201 49 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 2 positioned 57 201 45 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 44 201 43 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 44 201 44 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 52 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 43 202 41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 47 201 57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 53 201 48 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 43 204 47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 51 201 50 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 48 201 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 51 209 57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 51 209 58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 52 209 58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 53 209 57 minecraft:short_grass keep
execute if score #zs room matches 3 positioned 45 201 55 run function rlk:room/prop/p_birch
execute if score #zs room matches 3 positioned 55 201 47 run function rlk:room/prop/p_oak_big
return 3
