# 구역 건설 (boss2_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 32 200 1 34 200 2 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 30 47 200 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 200 6 29 200 9 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 36 200 19 39 200 20 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 22 200 11 25 200 13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 21 200 30 23 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill 38 200 34 39 200 36 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 33 26 200 35 minecraft:gravel
execute if score #zs room matches 5 run fill 47 200 34 51 200 37 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 20 36 200 22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 42 200 11 46 200 12 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 204 19 20 204 19 minecraft:tuff
execute if score #zs room matches 5 run fill 20 209 10 20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 5 20 204 10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 0 21 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 30 206 0 31 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 35 210 0 38 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 202 0 38 205 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 28 209 0 33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 204 0 32 207 0 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 33 20 209 34 minecraft:tuff
execute if score #zs room matches 5 run fill 20 202 33 20 205 37 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 23 20 203 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 25 20 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 209 39 22 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 202 39 26 204 39 minecraft:tuff
execute if score #zs room matches 5 run fill 26 206 39 31 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 207 39 35 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 14 59 208 18 minecraft:andesite
execute if score #zs room matches 5 run fill 59 209 8 59 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 6 59 209 6 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 207 5 59 208 8 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 4 59 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 42 201 0 44 203 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 206 0 56 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 208 0 44 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 44 210 0 47 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 45 208 0 49 210 0 minecraft:tuff
execute if score #zs room matches 5 run fill 43 209 0 46 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 202 36 59 202 36 minecraft:andesite
execute if score #zs room matches 5 run fill 59 205 34 59 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 207 32 59 207 34 minecraft:andesite
execute if score #zs room matches 5 run fill 59 202 20 59 202 21 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 209 39 50 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 204 39 53 205 39 minecraft:tuff
execute if score #zs room matches 5 run fill 56 206 39 57 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 201 39 53 202 39 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 positioned 29 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 56 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 48 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 48 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 58 201 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 25 201 7 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 45 201 1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 24 201 28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 51 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 24 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 54 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 41 201 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 42 201 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 41 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 30 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 50 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 33 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 29 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 51 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 56 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 33 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 21 201 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 47 201 34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 22 201 5 run function rlk:room/prop/p_grass
return 6
