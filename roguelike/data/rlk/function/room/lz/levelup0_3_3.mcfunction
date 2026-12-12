# 구역 건설 (levelup0_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 47 200 -8 48 200 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 200 -11 44 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill 40 207 -9 40 207 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 201 -9 59 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 59 203 -15 59 203 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 59 202 -19 59 203 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 58 210 -20 58 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 45 209 -20 47 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 201 -20 51 203 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 209 -20 47 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 209 -1 47 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 209 -1 46 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 58 203 -1 58 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 51 210 -1 54 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 44 209 -1 49 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 208 -1 48 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 56 201 -19 58 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -18 55 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -17 56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 -15 54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -14 55 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -7 56 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -6 58 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -17 58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -17 58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -16 56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 -16 56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -14 56 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -14 56 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -13 58 202 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 -13 58 203 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 -17 54 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 -19 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned 47 201 -17 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 57 201 -3 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 57 204 -12 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 44 201 -19 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 41 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 50 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 56 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 57 204 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 43 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 54 209 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 54 209 -16 minecraft:azalea_leaves[persistent=true] keep
return 3
