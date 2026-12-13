# 구역 건설 (levelup10_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 41 200 -18 43 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 201 -9 40 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 40 209 -2 40 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 202 -3 40 204 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 209 -13 40 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 -5 40 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 202 -20 59 204 -15 minecraft:andesite
execute if score #zs room matches 2 run fill 59 210 -16 59 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 207 -7 59 207 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 59 205 -19 59 205 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 -4 59 202 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 49 201 -20 52 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 49 201 -20 54 201 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 54 206 -20 54 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 55 203 -20 59 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 54 201 -1 58 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 202 -1 49 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 46 210 -1 46 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 204 -1 43 205 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:andesite
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:stone
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 -14 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 56 201 -5 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 56 201 -17 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 55 201 -8 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 41 201 -6 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 51 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 46 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 46 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 50 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 55 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 55 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 41 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 49 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 56 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 43 208 -13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 44 208 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 44 208 -12 minecraft:azalea_leaves[persistent=true] keep
return 3
