# 구역 건설 (levelup7_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 59 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 46 200 23 49 200 25 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 48 200 26 50 200 27 minecraft:rooted_dirt
execute if score #zs room matches 6 run fill 40 210 34 40 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 40 201 29 40 203 32 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 40 209 22 40 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 204 23 40 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 40 204 37 40 206 38 minecraft:tuff
execute if score #zs room matches 8 run fill 40 209 23 40 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 208 31 59 209 33 minecraft:moss_block
execute if score #zs room matches 8 run fill 59 201 20 59 202 22 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 59 210 22 59 210 24 minecraft:andesite
execute if score #zs room matches 8 run fill 59 206 21 59 206 24 minecraft:andesite
execute if score #zs room matches 8 run fill 54 205 20 59 206 20 minecraft:cobblestone
execute if score #zs room matches 8 run fill 53 210 20 57 210 20 minecraft:moss_block
execute if score #zs room matches 8 run fill 51 210 20 51 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 209 20 44 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 50 205 20 53 207 20 minecraft:granite
execute if score #zs room matches 8 run fill 46 206 20 46 209 20 minecraft:tuff
execute if score #zs room matches 8 run fill 49 207 39 53 209 39 minecraft:cobblestone
execute if score #zs room matches 8 run fill 40 204 39 41 204 39 minecraft:moss_block
execute if score #zs room matches 8 run fill 41 204 39 42 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 44 210 39 49 210 39 minecraft:cobblestone
execute if score #zs room matches 8 run fill 47 206 39 52 207 39 minecraft:andesite
execute if score #zs room matches 8 run fill 47 203 39 47 204 39 minecraft:moss_block
execute if score #zs room matches 8 run fill 56 201 30 58 201 38 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 31 55 201 38 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 33 43 201 38 minecraft:podzol
execute if score #zs room matches 8 run fill 44 201 34 44 201 38 minecraft:podzol
execute if score #zs room matches 8 run fill 53 201 35 54 201 37 minecraft:podzol
execute if score #zs room matches 8 run fill 54 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 8 run fill 46 201 37 50 205 38 minecraft:stone
execute if score #zs room matches 8 run fill 46 206 37 50 206 38 minecraft:podzol
execute if score #zs room matches 8 positioned 43 201 21 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 56 201 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 41 201 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 56 202 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 58 202 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 54 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 47 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 54 202 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock 48 207 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 50 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 46 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 49 207 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 47 207 37 minecraft:azalea_leaves[persistent=true] keep
return 9
