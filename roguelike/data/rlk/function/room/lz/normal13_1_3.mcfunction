# 구역 건설 (normal13_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 -19 17 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 210 -17 0 210 -16 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 -13 0 210 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -15 0 204 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -16 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -18 0 209 -14 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 -4 19 210 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -6 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -20 19 201 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 -18 19 202 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 209 -20 16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 207 -20 9 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 209 -20 8 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 204 -1 11 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 202 -1 17 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 209 -1 17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -19 3 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -11 2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -11 5 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -9 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 7 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 6 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -2 2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -11 4 207 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 3 208 -11 4 208 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -10 4 207 -10 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 -10 4 208 -10 minecraft:podzol
execute if score #zs room matches 2 positioned 13 201 -2 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 10 201 -7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 7 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 11 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 201 -2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 3 202 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 4 209 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 11 201 -5 run function rlk:room/prop/p_oak_big
return 3
