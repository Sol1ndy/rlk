# 구역 건설 (normal27_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 -9 10 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 2 200 -15 5 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill 0 203 -11 0 206 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 209 -13 0 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 -20 0 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 -4 0 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 -18 0 209 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -11 0 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -8 19 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -16 19 210 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 -20 19 202 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 -10 19 210 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 -17 19 207 -14 minecraft:granite
execute if score #zs room matches 2 run fill 7 209 -20 12 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 201 -20 13 204 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 204 -20 3 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 8 210 -20 12 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 209 -20 11 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 209 -20 4 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 201 -1 4 201 -1 minecraft:granite
execute if score #zs room matches 2 run fill 0 203 -1 1 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 6 208 -1 10 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 204 -1 10 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -10 5 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -9 1 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -9 5 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 9 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -4 9 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 8 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -9 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -9 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -8 1 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -7 4 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -5 5 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -4 1 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 8 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 8 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 8 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -3 8 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -2 3 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -2 3 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 7 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 7 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 2 203 -7 3 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -5 1 202 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 -5 1 203 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -5 4 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 4 203 -5 4 203 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 5 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -4 5 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 6 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 6 203 -3 minecraft:podzol
execute if score #zs room matches 2 positioned 17 201 -8 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 1 202 -10 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 4 204 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 4 203 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 15 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 18 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 10 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 1 202 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 10 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 11 201 -4 run function rlk:room/prop/p_litter
return 3
