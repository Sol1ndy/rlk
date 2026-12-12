# 구역 건설 (first11_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 210 33 0 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 23 0 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 32 0 208 35 minecraft:granite
execute if score #zs room matches 2 run fill 19 203 27 19 203 30 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 23 19 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 35 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 2 201 20 2 204 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 203 20 8 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 208 20 14 210 20 minecraft:tuff
execute if score #zs room matches 2 run fill 4 207 20 4 208 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 204 20 18 205 20 minecraft:andesite
execute if score #zs room matches 2 run fill 15 210 39 18 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 204 39 15 207 39 minecraft:tuff
execute if score #zs room matches 2 run fill 10 209 39 12 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 39 3 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 10 205 39 13 207 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 6 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 36 6 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 36 13 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 37 5 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 37 14 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 36 12 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 36 12 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 37 13 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 37 13 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 30 1 205 31 minecraft:andesite
execute if score #zs room matches 2 run fill 1 206 30 1 206 31 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 26 1 205 29 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 26 1 206 29 minecraft:podzol
execute if score #zs room matches 2 positioned 10 203 37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 15 201 35 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 3 201 36 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 3 201 32 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 18 201 21 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned 5 201 21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 5 201 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 15 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 2 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 2 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 33 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 15 201 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 1 207 26 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 207 28 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 207 30 minecraft:azalea_leaves[persistent=true] keep
return 3
