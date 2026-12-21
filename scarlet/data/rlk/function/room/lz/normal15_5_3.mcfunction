# 구역 건설 (normal15_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 21 200 -54 22 200 -53 minecraft:moss_block
execute if score #zs room matches 3 run fill 18 200 -54 22 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 37 200 -57 38 200 -55 minecraft:gravel
execute if score #zs room matches 3 run fill 18 200 -46 19 200 -45 minecraft:gravel
execute if score #zs room matches 3 run fill 0 209 -52 0 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -52 0 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -47 0 209 -44 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 -56 0 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 209 -60 15 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 204 -60 17 207 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 15 210 -60 19 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 15 209 -60 19 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 207 -60 14 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 8 209 -60 10 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 17 210 -41 19 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 11 210 -41 13 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 205 -53 39 208 -49 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 207 -48 39 208 -47 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 210 -50 39 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 22 202 -60 25 205 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 26 208 -60 26 210 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 24 206 -60 29 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 209 -60 35 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -41 23 204 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 207 -41 29 209 -41 minecraft:granite
execute if score #zs room matches 4 run fill 34 209 -41 34 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 27 209 -41 27 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 8 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -59 17 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -58 8 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -58 24 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -57 7 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -57 25 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -56 8 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -55 24 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -54 15 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -49 14 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -59 16 201 -59 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -59 16 202 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -58 11 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -58 11 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -58 17 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -58 17 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -57 10 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:andesite
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:andesite
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:stone
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:andesite
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:stone
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:andesite
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:podzol
execute if score #zs room matches 4 positioned 4 201 -48 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned 33 201 -55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned 15 201 -43 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned 5 201 -52 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 4 positioned 31 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 31 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 15 202 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 5 201 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 31 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 13 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 4 201 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 9 203 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 3 201 -48 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 23 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 11 207 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 11 207 -45 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 12 207 -46 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 13 207 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -58 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 19 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 20 209 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 21 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 21 209 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 22 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 22 209 -58 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 26 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 26 209 -54 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 27 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 28 209 -50 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 28 209 -49 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 29 209 -49 minecraft:short_grass keep
execute if score #zs room matches 5 positioned 17 201 -45 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 5 positioned 23 201 -45 run function rlk:room/prop/p_birch
execute if score #zs room matches 5 positioned 32 201 -51 run function rlk:room/prop/p_birch
execute if score #zs room matches 5 positioned 18 201 -46 run function rlk:room/prop/p_wildflower
return 5
