# 구역 건설 (levelup7_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 32 200 48 34 200 49 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 205 52 20 207 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 42 20 210 43 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 205 46 20 207 49 minecraft:andesite
execute if score #zs room matches 2 run fill 20 202 48 20 203 53 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 42 39 210 45 minecraft:tuff
execute if score #zs room matches 2 run fill 39 209 53 39 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 42 39 202 47 minecraft:andesite
execute if score #zs room matches 2 run fill 39 206 52 39 206 55 minecraft:moss_block
execute if score #zs room matches 2 run fill 32 203 40 37 204 40 minecraft:andesite
execute if score #zs room matches 2 run fill 28 204 40 32 205 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 25 210 40 27 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 207 40 21 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 20 205 40 20 205 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 206 59 25 208 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 203 59 30 204 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 34 209 59 34 209 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 32 210 59 36 210 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 23 201 42 23 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 43 22 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 46 25 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 47 21 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 44 21 206 46 minecraft:andesite
execute if score #zs room matches 2 run fill 21 207 44 21 207 46 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 43 21 206 43 minecraft:stone
execute if score #zs room matches 2 run fill 21 207 43 21 207 43 minecraft:podzol
execute if score #zs room matches 2 run fill 20 186 51 25 199 57 minecraft:stone
execute if score #zs room matches 3 run fill 21 186 52 24 186 56 minecraft:dirt
execute if score #zs room matches 3 run fill 21 187 52 24 188 56 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 189 52 24 201 56 minecraft:air
execute if score #zs room matches 3 positioned 30 201 55 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 3 positioned 35 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 33 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 38 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 21 201 57 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 33 201 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 24 201 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 23 202 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 32 201 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 run setblock 21 208 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 21 208 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 21 208 46 minecraft:azalea_leaves[persistent=true] keep
return 4
