# 구역 건설 (root4_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 -19 24 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 24 200 -11 25 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill 20 204 -15 20 205 -14 minecraft:granite
execute if score #zs room matches 2 run fill 20 208 -4 20 210 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 20 202 -7 20 202 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 205 -10 20 207 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -2 20 210 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 39 201 -19 39 202 -19 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 208 -4 39 209 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 39 210 -13 39 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -17 39 210 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 39 204 -11 39 207 -8 minecraft:granite
execute if score #zs room matches 2 run fill 23 204 -20 26 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 210 -20 31 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 26 201 -20 26 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 209 -20 33 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 38 204 -20 38 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 37 202 -20 38 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 35 209 -1 35 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 207 -1 27 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 203 -1 26 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 33 201 -1 33 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 207 -1 34 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:andesite
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:stone
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 -15 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 35 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 33 203 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 21 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 38 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 30 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 24 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 33 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 23 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 37 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 29 207 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -16 minecraft:short_grass keep
return 3
