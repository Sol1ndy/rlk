# 구역 건설 (normal8_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 39 215 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 215 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 214 -19 38 214 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 35 205 -8 37 205 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 205 -12 32 205 -10 minecraft:gravel
execute if score #zs room matches 5 run fill 32 205 -16 33 205 -14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 215 -20 20 215 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 -6 20 204 -4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 204 -6 20 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -8 20 210 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 39 214 -9 39 215 -6 minecraft:andesite
execute if score #zs room matches 5 run fill 39 213 -13 39 214 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 215 -14 39 215 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -18 39 208 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 214 -12 39 214 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 29 203 -20 34 205 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 25 214 -20 25 214 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 201 -20 39 204 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 27 213 -20 31 213 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 29 206 -20 33 208 -20 minecraft:granite
execute if score #zs room matches 5 run fill 34 214 -20 37 215 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 210 -1 24 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 31 209 -1 34 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 20 213 -1 20 214 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 21 201 -19 31 204 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 21 205 -19 31 205 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -19 38 204 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 35 205 -19 38 205 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -18 34 204 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 32 205 -18 34 205 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -12 21 204 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 21 205 -12 21 205 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -12 31 204 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 23 205 -12 31 205 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 -6 31 204 -6 minecraft:dirt
execute if score #zs room matches 8 run fill 26 205 -6 31 205 -6 minecraft:podzol
execute if score #zs room matches 9 run fill 30 201 -5 31 204 -2 minecraft:dirt
execute if score #zs room matches 10 run fill 30 205 -5 31 205 -2 minecraft:podzol
execute if score #zs room matches 11 run fill 34 201 -5 34 204 -5 minecraft:dirt
execute if score #zs room matches 12 run fill 34 205 -5 34 205 -5 minecraft:podzol
execute if score #zs room matches 12 run fill 29 201 -4 29 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 29 205 -4 29 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 28 201 -2 28 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 28 205 -2 28 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 22 201 -12 22 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 22 206 -12 22 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 21 201 -11 21 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 21 206 -11 21 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 23 201 -6 25 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 23 206 -6 25 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 26 201 -5 29 205 -5 minecraft:dirt
execute if score #zs room matches 12 run fill 26 206 -5 29 206 -5 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 -5 33 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 32 206 -5 33 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 26 201 -4 28 205 -3 minecraft:dirt
execute if score #zs room matches 12 run fill 26 206 -4 28 206 -3 minecraft:podzol
execute if score #zs room matches 12 run fill 34 201 -4 38 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 34 206 -4 38 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 26 201 -2 27 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill 26 206 -2 27 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 -19 32 210 -19 minecraft:andesite
execute if score #zs room matches 12 run fill 32 211 -19 32 211 -19 minecraft:podzol
execute if score #zs room matches 12 run fill 33 201 -19 34 210 -19 minecraft:stone
execute if score #zs room matches 12 run fill 33 211 -19 34 211 -19 minecraft:podzol
execute if score #zs room matches 12 positioned 30 206 -16 run function rlk:room/prop/p_lantern
execute if score #zs room matches 12 positioned 28 206 -15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 12 positioned 32 206 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned 35 206 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned 27 206 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 36 206 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 31 206 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 30 206 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 12 positioned 29 206 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 25 207 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 run setblock 32 212 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 33 212 -19 minecraft:azalea_leaves[persistent=true] keep
return 13
