# 구역 건설 (first11_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -60 40 214 -41 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -60 59 214 -41 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -60 58 214 -60 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -41 58 214 -41 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -59 58 213 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 214 -59 58 214 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 57 205 -57 58 205 -55 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 52 205 -49 54 205 -46 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 40 212 -44 40 214 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 40 214 -51 40 215 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 -47 40 202 -44 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 207 -51 40 207 -47 minecraft:granite
execute if score #zs room matches 2 run fill 40 206 -56 40 207 -56 minecraft:granite
execute if score #zs room matches 2 run fill 59 206 -48 59 208 -44 minecraft:tuff
execute if score #zs room matches 2 run fill 59 215 -58 59 215 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 215 -45 59 215 -42 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 212 -60 46 214 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 51 215 -60 54 215 -60 minecraft:tuff
execute if score #zs room matches 2 run fill 52 202 -60 53 202 -60 minecraft:granite
execute if score #zs room matches 2 run fill 46 214 -41 46 215 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 215 -41 42 215 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 52 214 -41 53 215 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 44 202 -41 45 204 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 50 210 -41 54 213 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 40 215 -60 40 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 215 -60 59 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -60 58 215 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -41 58 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -59 58 215 -42 minecraft:air
execute if score #zs room matches 3 run fill 41 201 -59 41 204 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 41 205 -59 41 205 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 54 201 -59 58 204 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 54 205 -59 58 205 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -56 45 204 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 42 205 -56 45 205 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 -56 53 204 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 53 205 -56 53 205 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -54 52 204 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 46 205 -54 52 205 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -45 48 204 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 46 205 -45 48 205 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -44 47 204 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 46 205 -44 47 205 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -44 58 204 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 55 205 -44 58 205 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -59 43 205 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 42 206 -59 43 206 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -57 45 205 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 44 206 -57 45 206 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -56 46 205 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 46 206 -56 46 206 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -56 52 205 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 51 206 -56 52 206 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -55 50 205 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 47 206 -55 50 206 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -45 53 205 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 49 206 -45 53 206 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -44 48 205 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 48 206 -44 48 206 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -44 54 205 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 54 206 -44 54 206 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -59 48 206 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 44 207 -59 48 207 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -57 46 206 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 46 207 -57 46 207 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -56 50 206 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 49 207 -56 50 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -59 50 212 -57 minecraft:andesite
execute if score #zs room matches 4 run fill 49 213 -59 50 213 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -58 53 212 -57 minecraft:andesite
execute if score #zs room matches 4 run fill 51 213 -58 53 213 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -57 48 212 -56 minecraft:andesite
execute if score #zs room matches 4 run fill 48 213 -57 48 213 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -59 53 212 -59 minecraft:stone
execute if score #zs room matches 4 run fill 51 213 -59 53 213 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -57 47 212 -56 minecraft:stone
execute if score #zs room matches 4 run fill 47 213 -57 47 213 -56 minecraft:podzol
execute if score #zs room matches 4 positioned 55 206 -45 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned 51 207 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 54 206 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 44 206 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 58 206 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 43 207 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 49 206 -50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 run setblock 47 214 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 49 214 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 50 214 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 50 214 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 214 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 214 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 214 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 52 214 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 52 214 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 52 214 -57 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 53 214 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 214 -58 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 53 214 -57 minecraft:short_grass keep
return 5
