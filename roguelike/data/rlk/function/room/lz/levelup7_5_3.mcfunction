# 구역 건설 (levelup7_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -42 208 39 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 40 -41 208 58 minecraft:air
execute if score #zs room matches 2 run fill -59 209 40 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 40 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -22 209 40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 59 -22 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 4 run fill -40 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -52 200 46 -48 200 49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -49 200 22 -48 200 25 minecraft:moss_block
execute if score #zs room matches 4 run fill -44 200 51 -41 200 53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -29 200 51 -27 200 53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 22 -50 200 23 minecraft:moss_block
execute if score #zs room matches 4 run fill -58 200 52 -54 200 55 minecraft:gravel
execute if score #zs room matches 4 run fill -48 200 30 -45 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill -47 200 29 -46 200 31 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 200 51 -26 200 53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -47 200 22 -44 200 25 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 210 27 -60 210 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 22 -60 203 22 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 207 21 -60 209 24 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 30 -60 206 30 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 20 -60 201 22 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 31 -60 201 31 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 33 -41 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 207 35 -41 208 35 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -41 205 25 -41 207 29 minecraft:andesite
execute if score #zs room matches 4 run fill -41 210 27 -41 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 32 -41 210 32 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 207 20 -46 210 20 minecraft:tuff
execute if score #zs room matches 4 run fill -49 205 20 -45 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 56 -60 202 57 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 41 -60 202 46 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 204 44 -60 207 44 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 207 44 -60 209 45 minecraft:andesite
execute if score #zs room matches 4 run fill -56 209 59 -52 209 59 minecraft:tuff
execute if score #zs room matches 4 run fill -46 201 59 -41 201 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 59 -56 205 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -44 201 59 -43 204 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -21 208 49 -21 210 53 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 52 -21 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 48 -21 203 49 minecraft:granite
execute if score #zs room matches 4 run fill -21 210 50 -21 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 201 40 -35 202 40 minecraft:tuff
execute if score #zs room matches 4 run fill -25 209 40 -23 210 40 minecraft:andesite
execute if score #zs room matches 4 run fill -36 203 40 -36 206 40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -32 201 59 -29 204 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 203 59 -32 204 59 minecraft:andesite
execute if score #zs room matches 4 run fill -33 201 59 -33 201 59 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -42 210 39 minecraft:air
execute if score #zs room matches 4 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 40 -41 210 58 minecraft:air
execute if score #zs room matches 4 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 4 run fill -59 201 23 -56 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 24 -54 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 25 -56 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 25 -53 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 26 -53 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 27 -54 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 27 -52 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 31 -54 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 33 -55 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 34 -57 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 37 -46 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 38 -51 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 38 -45 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 39 -52 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 39 -42 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 41 -38 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 41 -33 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 41 -26 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 42 -47 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 42 -37 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 43 -50 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 43 -47 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 44 -33 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 44 -27 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 45 -48 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 45 -46 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 46 -45 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 46 -29 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 49 -40 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 50 -37 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 49 -37 201 49 minecraft:andesite
execute if score #zs room matches 5 run fill -37 202 49 -37 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 25 -57 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 25 -57 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 27 -56 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -54 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 28 -54 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 31 -55 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 31 -55 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 40 -41 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 40 -41 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 41 -45 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 41 -45 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 41 -39 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 41 -39 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 41 -28 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 41 -28 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 42 -46 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 42 -46 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 42 -38 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 42 -38 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 46 -44 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 46 -44 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 47 -40 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 47 -40 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 49 -38 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 49 -38 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 44 -35 202 45 minecraft:andesite
execute if score #zs room matches 5 run fill -36 203 44 -35 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 48 -37 202 48 minecraft:andesite
execute if score #zs room matches 5 run fill -39 203 48 -37 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 42 -40 202 45 minecraft:dirt
execute if score #zs room matches 5 run fill -44 203 42 -40 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 46 -40 202 46 minecraft:dirt
execute if score #zs room matches 5 run fill -43 203 46 -40 203 46 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 44 -37 202 47 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 44 -37 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 46 -35 202 48 minecraft:stone
execute if score #zs room matches 5 run fill -36 203 46 -35 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 43 -53 206 43 minecraft:andesite
execute if score #zs room matches 5 run fill -54 207 43 -53 207 43 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 57 -38 206 57 minecraft:andesite
execute if score #zs room matches 5 run fill -39 207 57 -38 207 57 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 44 -53 206 44 minecraft:stone
execute if score #zs room matches 5 run fill -54 207 44 -53 207 44 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 57 -40 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -41 207 57 -40 207 58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 58 -38 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -39 207 58 -38 207 58 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 26 -54 207 26 minecraft:andesite
execute if score #zs room matches 5 run fill -54 208 26 -54 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 25 -55 207 27 minecraft:stone
execute if score #zs room matches 5 run fill -55 208 25 -55 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 26 -56 207 26 minecraft:stone
execute if score #zs room matches 5 run fill -56 208 26 -56 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 30 -42 207 33 minecraft:stone
execute if score #zs room matches 5 run fill -44 208 30 -42 208 33 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 43 -48 207 44 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 43 -48 208 44 minecraft:podzol
execute if score #zs room matches 5 positioned -33 201 56 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -54 202 31 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -48 201 26 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -36 201 54 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -46 201 28 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned -43 201 23 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -59 202 23 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -44 201 50 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned -59 203 31 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -31 201 55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -59 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -48 202 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -49 201 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -48 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -53 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -45 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -48 202 39 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -57 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -45 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -45 201 53 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -56 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -50 202 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -33 201 56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -46 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -58 203 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -59 201 42 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -41 201 50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -50 201 50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -58 201 45 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -47 202 37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 run setblock -56 209 26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -55 209 26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -54 208 43 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -54 208 44 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -53 208 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -53 208 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -48 209 43 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -44 209 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -44 209 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -44 209 33 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -43 209 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -43 209 31 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -42 209 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -42 209 31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -42 209 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -41 208 57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -41 208 58 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -40 208 57 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -40 208 58 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -39 208 58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 208 57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 208 58 minecraft:short_grass keep
execute if score #zs room matches 6 positioned -31 201 52 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -40 201 54 run function rlk:room/prop/p_birch
execute if score #zs room matches 6 positioned -49 201 28 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -57 201 45 run function rlk:room/prop/p_oak
return 6
