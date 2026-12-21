# 구역 건설 (normal2_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 -16 22 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 26 200 -8 27 200 -5 minecraft:gravel
execute if score #zs room matches 2 run fill 25 200 -9 29 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 200 -11 33 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -17 20 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -3 20 204 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 205 -9 20 208 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 -12 20 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 204 -17 39 205 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -4 39 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -13 39 203 -8 minecraft:andesite
execute if score #zs room matches 2 run fill 39 209 -16 39 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -20 39 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -20 39 202 -20 minecraft:granite
execute if score #zs room matches 2 run fill 33 210 -20 33 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 31 208 -20 33 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 23 210 -1 28 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 23 203 -1 28 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 22 201 -1 26 201 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 24 202 -1 24 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 26 204 -1 28 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 29 210 -1 34 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 28 201 -5 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned 26 201 -17 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 26 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 31 202 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 37 201 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 23 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 33 203 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 24 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 30 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 30 203 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 28 209 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 29 209 -2 minecraft:short_grass keep
return 3
