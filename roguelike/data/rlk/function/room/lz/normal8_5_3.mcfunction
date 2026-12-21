# 구역 건설 (normal8_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -59 12 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -59 0 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -51 0 201 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -59 19 201 -57 minecraft:granite
execute if score #zs room matches 2 run fill 19 210 -46 19 210 -46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -45 19 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -56 19 202 -52 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 208 -49 19 208 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 201 -60 8 203 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 204 -60 19 206 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 210 -60 14 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 203 -60 5 206 -60 minecraft:granite
execute if score #zs room matches 2 run fill 4 208 -60 8 210 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 201 -41 13 204 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 1 202 -41 1 205 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 15 204 -41 19 206 -41 minecraft:granite
execute if score #zs room matches 2 run fill 10 206 -41 12 208 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 210 -41 11 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -59 5 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -57 6 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -52 18 201 -51 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -50 15 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -47 18 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -50 18 201 -48 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -50 18 202 -48 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -56 9 206 -56 minecraft:andesite
execute if score #zs room matches 2 run fill 8 207 -56 9 207 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -57 9 206 -57 minecraft:stone
execute if score #zs room matches 2 run fill 8 207 -57 9 207 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 7 186 -45 19 199 -41 minecraft:stone
execute if score #zs room matches 3 run fill 8 186 -44 18 186 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 8 187 -44 18 188 -42 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 189 -44 18 201 -42 minecraft:air
execute if score #zs room matches 3 positioned 11 201 -55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 3 positioned 15 201 -54 run function rlk:room/prop/p_hay
execute if score #zs room matches 3 positioned 15 201 -57 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 3 positioned 2 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 7 201 -52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 3 201 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 9 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 4 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 13 201 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 4 201 -54 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 run setblock 8 208 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 9 208 -57 minecraft:short_grass keep
return 4
