# 구역 건설 (normal5_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 -14 7 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 3 200 -3 7 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -8 0 206 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -8 0 210 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -1 0 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 -13 0 209 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -12 19 210 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 204 -16 19 205 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 210 -17 19 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 205 -16 19 207 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 209 -20 13 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 207 -20 9 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 203 -20 2 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 12 210 -1 17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 207 -1 18 209 -1 minecraft:granite
execute if score #zs room matches 2 run fill 15 202 -1 19 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 17 201 -1 19 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 210 -1 6 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:podzol
execute if score #zs room matches 2 positioned 2 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 8 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 11 201 -15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 6 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 3 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 4 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 12 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 8 201 -17 run function rlk:room/prop/p_grass
return 3
