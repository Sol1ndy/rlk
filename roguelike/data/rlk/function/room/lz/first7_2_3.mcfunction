# 구역 건설 (first7_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 6 25 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 30 200 7 31 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 34 200 12 38 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 31 200 12 35 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 20 207 17 20 208 17 minecraft:tuff
execute if score #zs room matches 2 run fill 20 209 13 20 210 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 1 20 209 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 202 7 20 203 9 minecraft:andesite
execute if score #zs room matches 2 run fill 20 208 11 20 208 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 204 11 39 205 13 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 205 13 39 208 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 206 6 39 206 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 208 0 32 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 39 208 0 39 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 29 206 0 31 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill 28 205 0 28 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill 38 203 19 39 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 32 209 19 35 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 210 19 27 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 210 19 27 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 32 202 19 37 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill 30 205 19 35 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 1 22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 1 30 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 3 25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 4 26 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 5 30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 15 33 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 16 25 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 16 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 1 24 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 1 24 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 1 29 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 1 29 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 2 29 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 2 29 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 3 26 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 3 26 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 4 28 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 4 28 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 16 32 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 16 32 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 18 26 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 18 26 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 1 27 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill 25 203 1 27 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 2 28 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill 26 203 2 28 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 3 28 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 27 203 3 28 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 3 31 207 4 minecraft:andesite
execute if score #zs room matches 2 run fill 30 208 3 31 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 18 32 207 18 minecraft:andesite
execute if score #zs room matches 2 run fill 30 208 18 32 208 18 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 18 29 207 18 minecraft:stone
execute if score #zs room matches 2 run fill 27 208 18 29 208 18 minecraft:podzol
execute if score #zs room matches 2 positioned 34 201 1 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 29 202 15 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 27 204 1 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 32 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 26 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 201 14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 22 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 26 203 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 32 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 25 202 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 38 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 27 209 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 28 209 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 18 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 31 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 31 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 31 209 18 minecraft:azalea_leaves[persistent=true] keep
return 3
