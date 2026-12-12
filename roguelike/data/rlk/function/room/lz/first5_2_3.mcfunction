# 구역 건설 (first5_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 22 200 15 26 200 18 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 210 14 20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 205 9 20 206 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 207 4 20 209 6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 209 6 20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 8 20 203 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 210 6 39 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 208 0 39 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 1 39 201 2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 206 17 39 207 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 206 11 39 208 12 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 27 202 0 28 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 21 207 0 24 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 23 210 0 26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 201 19 31 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 33 201 19 37 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 27 206 19 31 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 27 203 19 29 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill 31 204 19 35 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 206 19 30 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 25 201 1 34 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 2 34 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 3 32 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 4 32 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 4 37 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 5 36 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 6 35 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 1 24 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 1 24 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 4 34 207 4 minecraft:andesite
execute if score #zs room matches 2 run fill 33 208 4 34 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 1 38 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 35 208 1 38 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 3 34 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 3 34 208 3 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 7 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 2 positioned 29 202 4 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 21 201 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 38 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 32 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 26 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 37 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 21 202 3 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 31 202 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 28 202 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 33 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 34 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 36 209 2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 36 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 37 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 37 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 38 209 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 38 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 38 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 36 201 12 run function rlk:room/prop/p_oak
return 3
