# 구역 건설 (levelup9_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 59 210 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 210 58 minecraft:air
execute if score #zs room matches 3 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 45 200 48 48 200 50 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 41 48 200 43 minecraft:rooted_dirt
execute if score #zs room matches 6 run fill 40 204 56 40 206 56 minecraft:granite
execute if score #zs room matches 7 run fill 40 209 47 40 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 209 47 40 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 209 48 40 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 201 56 40 201 59 minecraft:tuff
execute if score #zs room matches 8 run fill 59 209 47 59 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 203 53 59 206 53 minecraft:andesite
execute if score #zs room matches 8 run fill 59 209 40 59 210 45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 206 43 59 208 48 minecraft:andesite
execute if score #zs room matches 8 run fill 59 204 48 59 205 49 minecraft:andesite
execute if score #zs room matches 8 run fill 48 202 40 51 204 40 minecraft:tuff
execute if score #zs room matches 8 run fill 53 210 40 54 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 209 40 50 209 40 minecraft:moss_block
execute if score #zs room matches 8 run fill 40 203 40 40 203 40 minecraft:moss_block
execute if score #zs room matches 8 run fill 55 202 40 57 204 40 minecraft:tuff
execute if score #zs room matches 8 run fill 40 202 59 45 203 59 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 51 207 59 53 210 59 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 48 201 59 52 203 59 minecraft:moss_block
execute if score #zs room matches 8 run fill 44 209 59 49 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 58 208 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill 55 201 50 57 201 50 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 51 55 201 54 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 51 58 201 51 minecraft:podzol
execute if score #zs room matches 8 run fill 58 201 52 58 201 52 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 55 43 201 55 minecraft:podzol
execute if score #zs room matches 8 run fill 48 201 55 54 201 55 minecraft:podzol
execute if score #zs room matches 8 run fill 48 201 56 49 201 56 minecraft:podzol
execute if score #zs room matches 8 run fill 47 201 57 48 201 58 minecraft:podzol
execute if score #zs room matches 8 run fill 58 201 58 58 201 58 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 51 56 201 54 minecraft:dirt
execute if score #zs room matches 8 run fill 56 202 51 56 202 54 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 52 57 201 52 minecraft:dirt
execute if score #zs room matches 8 run fill 57 202 52 57 202 52 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 54 42 201 54 minecraft:dirt
execute if score #zs room matches 8 run fill 41 202 54 42 202 54 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 55 55 201 55 minecraft:dirt
execute if score #zs room matches 8 run fill 55 202 55 55 202 55 minecraft:podzol
execute if score #zs room matches 8 run fill 50 201 56 54 201 56 minecraft:dirt
execute if score #zs room matches 8 run fill 50 202 56 54 202 56 minecraft:podzol
execute if score #zs room matches 8 run fill 58 201 56 58 201 57 minecraft:dirt
execute if score #zs room matches 8 run fill 58 202 56 58 202 57 minecraft:podzol
execute if score #zs room matches 8 run fill 49 201 57 51 201 58 minecraft:dirt
execute if score #zs room matches 8 run fill 49 202 57 51 202 58 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 57 57 201 58 minecraft:dirt
execute if score #zs room matches 8 run fill 57 202 57 57 202 58 minecraft:podzol
execute if score #zs room matches 8 run fill 52 201 58 52 201 58 minecraft:dirt
execute if score #zs room matches 8 run fill 52 202 58 52 202 58 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 58 56 201 58 minecraft:dirt
execute if score #zs room matches 8 run fill 56 202 58 56 202 58 minecraft:podzol
execute if score #zs room matches 8 run fill 43 201 54 43 201 54 minecraft:stone
execute if score #zs room matches 8 run fill 43 202 54 43 202 54 minecraft:podzol
execute if score #zs room matches 8 run fill 44 201 48 44 202 51 minecraft:andesite
execute if score #zs room matches 8 run fill 44 203 48 44 203 51 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 47 43 202 53 minecraft:dirt
execute if score #zs room matches 8 run fill 41 203 47 43 203 53 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 55 56 202 57 minecraft:dirt
execute if score #zs room matches 8 run fill 56 203 55 56 203 57 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 56 55 202 58 minecraft:dirt
execute if score #zs room matches 8 run fill 55 203 56 55 203 58 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 56 57 202 56 minecraft:dirt
execute if score #zs room matches 8 run fill 57 203 56 57 203 56 minecraft:podzol
execute if score #zs room matches 8 run fill 52 201 57 54 202 57 minecraft:dirt
execute if score #zs room matches 8 run fill 52 203 57 54 203 57 minecraft:podzol
execute if score #zs room matches 8 run fill 53 201 58 54 202 58 minecraft:dirt
execute if score #zs room matches 8 run fill 53 203 58 54 203 58 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 46 44 202 46 minecraft:stone
execute if score #zs room matches 8 run fill 41 203 46 44 203 46 minecraft:podzol
execute if score #zs room matches 8 run fill 44 201 47 44 202 47 minecraft:stone
execute if score #zs room matches 8 run fill 44 203 47 44 203 47 minecraft:podzol
execute if score #zs room matches 8 run fill 44 201 52 44 202 53 minecraft:stone
execute if score #zs room matches 8 run fill 44 203 52 44 203 53 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 54 58 207 55 minecraft:andesite
execute if score #zs room matches 8 run fill 57 208 54 58 208 55 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 53 58 207 53 minecraft:stone
execute if score #zs room matches 8 run fill 57 208 53 58 208 53 minecraft:podzol
execute if score #zs room matches 8 run setblock 41 202 54 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 run setblock 41 201 55 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 run setblock 42 202 54 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 run setblock 42 201 55 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 run setblock 43 202 54 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 run setblock 43 201 55 minecraft:mossy_stone_brick_stairs[facing=north]
execute if score #zs room matches 8 positioned 51 202 55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 51 201 43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 51 201 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 47 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 57 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 56 201 41 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 47 201 44 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 56 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 58 202 52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 49 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock 57 209 54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 57 209 55 minecraft:short_grass keep
return 9
