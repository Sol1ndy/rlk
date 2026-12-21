# 구역 건설 (normal4_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -19 14 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 8 200 -8 12 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -19 0 210 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 -4 0 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -4 0 201 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -14 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -11 19 210 -7 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 -15 19 203 -13 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -17 19 210 -15 minecraft:granite
execute if score #zs room matches 2 run fill 19 201 -2 19 201 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 19 205 -17 19 206 -17 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -10 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 209 -20 16 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 10 207 -20 10 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 13 205 -20 16 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 201 -20 3 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 205 -20 11 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 209 -20 3 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 201 -1 5 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -1 4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 207 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -6 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -4 17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -2 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -2 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 14 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 14 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -3 5 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -3 5 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -3 14 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -3 14 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 5 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 5 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -2 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -2 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 12 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 12 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 14 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 13 208 -17 14 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -2 11 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -2 11 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 -19 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 17 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 3 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 14 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 14 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 14 203 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 7 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 6 203 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 5 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 203 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 6 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 7 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 10 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 13 209 -17 minecraft:azalea_leaves[persistent=true] keep
return 3
