# 구역 건설 (levelup10_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 35 47 200 38 minecraft:gravel
execute if score #zs room matches 2 run fill 40 202 32 40 203 37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 210 33 40 210 34 minecraft:andesite
execute if score #zs room matches 2 run fill 40 208 23 40 208 27 minecraft:andesite
execute if score #zs room matches 2 run fill 40 206 37 40 206 39 minecraft:tuff
execute if score #zs room matches 2 run fill 59 210 28 59 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 20 59 201 20 minecraft:andesite
execute if score #zs room matches 2 run fill 44 210 20 47 210 20 minecraft:granite
execute if score #zs room matches 2 run fill 48 207 20 50 208 20 minecraft:tuff
execute if score #zs room matches 2 run fill 48 210 39 52 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 208 39 44 210 39 minecraft:andesite
execute if score #zs room matches 2 run fill 49 205 39 52 208 39 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 33 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 57 201 30 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 55 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 54 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 45 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 57 201 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 48 201 32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 54 201 27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 44 201 28 run function rlk:room/prop/p_grass
return 3
