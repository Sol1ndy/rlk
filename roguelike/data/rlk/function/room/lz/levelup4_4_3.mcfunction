# 구역 건설 (levelup4_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 22 43 200 24 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 40 202 23 40 202 26 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 205 32 40 205 32 minecraft:tuff
execute if score #zs room matches 2 run fill 40 203 24 40 205 27 minecraft:tuff
execute if score #zs room matches 2 run fill 59 209 34 59 209 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 201 34 59 202 34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 210 20 59 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 207 20 51 210 20 minecraft:granite
execute if score #zs room matches 2 run fill 45 205 20 47 207 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 47 202 20 49 204 20 minecraft:andesite
execute if score #zs room matches 2 run fill 44 209 20 47 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill 53 205 20 55 206 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 55 204 20 58 206 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 44 202 39 48 204 39 minecraft:andesite
execute if score #zs room matches 2 run fill 41 210 39 46 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 54 204 39 59 204 39 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 39 52 202 39 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:podzol
execute if score #zs room matches 2 positioned 45 201 21 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 57 202 25 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 47 201 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 42 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 48 201 28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 55 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 57 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 55 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 51 208 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 51 208 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 52 208 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 55 201 33 run function rlk:room/prop/p_oak
return 3
