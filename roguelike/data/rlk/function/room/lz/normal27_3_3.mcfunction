# 구역 건설 (normal27_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 4 200 -59 7 200 -57 minecraft:gravel
execute if score #zs room matches 3 run fill 3 200 -47 4 200 -46 minecraft:gravel
execute if score #zs room matches 3 run fill 20 200 -52 22 200 -49 minecraft:gravel
execute if score #zs room matches 3 run fill 9 200 -48 13 200 -47 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 27 200 -57 30 200 -56 minecraft:gravel
execute if score #zs room matches 3 run fill 35 200 -53 36 200 -51 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 206 -49 0 209 -49 minecraft:andesite
execute if score #zs room matches 3 run fill 0 201 -43 0 202 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 202 -47 0 203 -42 minecraft:andesite
execute if score #zs room matches 3 run fill 0 209 -47 0 209 -42 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 8 210 -60 12 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 209 -60 9 210 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 2 201 -60 3 201 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 207 -60 16 207 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 5 205 -41 5 208 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 1 206 -41 4 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 9 209 -41 14 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 207 -46 39 208 -42 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 204 -49 39 205 -45 minecraft:andesite
execute if score #zs room matches 3 run fill 39 204 -51 39 206 -49 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 208 -50 39 208 -47 minecraft:andesite
execute if score #zs room matches 3 run fill 25 205 -60 27 207 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 35 201 -60 39 201 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 34 203 -60 39 204 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 33 201 -60 33 202 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 34 201 -60 34 203 -60 minecraft:granite
execute if score #zs room matches 3 run fill 35 203 -41 35 205 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 32 204 -41 36 207 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 34 208 -41 35 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 25 201 -41 25 203 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 28 207 -41 30 207 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -45 37 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -44 32 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -44 32 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -44 38 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 38 203 -44 38 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -59 20 205 -59 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -59 20 206 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 21 205 -59 minecraft:stone
execute if score #zs room matches 4 run fill 21 206 -59 21 206 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -48 30 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -48 30 207 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -42 27 206 -42 minecraft:stone
execute if score #zs room matches 4 run fill 25 207 -42 27 207 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 0 186 -60 8 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 positioned 31 201 -55 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 10 201 -48 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned 34 203 -46 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 36 201 -51 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 18 201 -57 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned 25 201 -45 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned 4 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 18 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 1 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 26 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 11 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 12 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 12 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 36 201 -59 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 18 201 -56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 27 201 -47 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 28 201 -54 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 6 201 -53 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 21 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 run setblock 19 207 -59 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 21 207 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 25 208 -42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 208 -42 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -48 minecraft:short_grass keep
execute if score #zs room matches 7 positioned 36 201 -54 run function rlk:room/prop/p_oak
return 7
