# 구역 건설 (levelup7_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 24 200 24 26 200 25 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 24 20 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 206 20 20 209 25 minecraft:granite
execute if score #zs room matches 2 run fill 20 210 24 20 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 204 30 20 206 31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 210 23 39 210 28 minecraft:andesite
execute if score #zs room matches 2 run fill 39 201 31 39 201 35 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 202 29 39 205 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 38 209 20 38 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 208 20 23 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 35 201 39 39 201 39 minecraft:tuff
execute if score #zs room matches 2 run fill 25 202 39 27 204 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 35 206 39 39 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 34 201 21 34 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 22 35 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 24 37 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 25 38 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 21 38 201 21 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 21 38 202 21 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 24 38 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 24 38 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 21 30 206 23 minecraft:stone
execute if score #zs room matches 2 run fill 28 207 21 30 207 23 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 23 34 207 24 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 23 34 208 24 minecraft:podzol
execute if score #zs room matches 2 positioned 37 201 34 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 23 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 201 34 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 22 201 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 35 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 25 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 35 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 28 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 28 208 22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 29 208 22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 30 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 208 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 208 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 33 209 24 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 34 209 23 minecraft:azalea_leaves[persistent=true] keep
return 3
