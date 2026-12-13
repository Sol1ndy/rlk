# 구역 건설 (normal14_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 209 -6 0 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -15 0 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -10 0 208 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 203 -10 0 203 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 0 205 -5 0 208 -4 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 -6 0 206 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 19 204 -9 19 207 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 210 -15 19 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -19 19 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 201 -20 8 203 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 -20 5 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 207 -20 6 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 1 210 -20 5 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 3 204 -20 4 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 208 -1 15 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 2 206 -1 2 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 209 -1 13 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 207 -1 19 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 204 -1 3 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -4 18 205 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 18 206 -4 18 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -7 18 205 -5 minecraft:stone
execute if score #zs room matches 2 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 -12 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 2 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 13 201 -5 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 14 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 10 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 6 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 11 201 -15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 4 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 18 207 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 207 -4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 207 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 207 -2 minecraft:azalea_leaves[persistent=true] keep
return 3
