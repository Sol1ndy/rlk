# 구역 건설 (levelup5_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -46 200 11 -43 200 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 200 36 -56 200 37 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 200 14 -56 200 15 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -57 200 12 -56 200 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 200 23 -32 200 25 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 200 27 -36 200 30 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 19 -60 201 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 2 -60 210 4 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 5 -60 205 10 minecraft:tuff
execute if score #zs room matches 4 run fill -60 208 4 -60 210 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 205 11 -60 208 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 0 -60 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 205 6 -41 206 10 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 207 6 -41 207 8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 205 6 -41 205 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 6 -41 210 9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -50 209 0 -45 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 0 -55 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 205 0 -45 207 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 20 -60 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 21 -60 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 205 23 -60 205 23 minecraft:andesite
execute if score #zs room matches 4 run fill -53 209 39 -48 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -52 206 39 -50 209 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -49 210 39 -47 210 39 minecraft:tuff
execute if score #zs room matches 4 run fill -49 205 39 -45 206 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -45 205 39 -43 205 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 207 39 -47 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -21 202 22 -21 203 24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 209 33 -21 210 38 minecraft:granite
execute if score #zs room matches 4 run fill -21 206 28 -21 207 31 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 209 22 -21 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 20 -21 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 204 20 -35 206 20 minecraft:andesite
execute if score #zs room matches 4 run fill -40 209 20 -35 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 202 20 -25 204 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -36 210 20 -32 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill -33 210 20 -33 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 204 20 -32 205 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 203 39 -39 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -31 204 39 -28 205 39 minecraft:andesite
execute if score #zs room matches 4 run fill -38 210 39 -38 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -28 203 39 -23 206 39 minecraft:granite
execute if score #zs room matches 5 run fill -33 204 39 -28 206 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -57 201 11 -57 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 13 -52 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 20 -53 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 21 -56 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 21 -47 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 22 -55 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 22 -48 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 22 -39 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 23 -51 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 23 -44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 23 -38 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 24 -45 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 24 -43 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 24 -41 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 25 -46 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 28 -57 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -55 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 29 -58 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 30 -59 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -43 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 31 -42 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 31 -29 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 32 -39 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 32 -34 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 32 -29 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 33 -58 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 33 -38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 33 -30 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -28 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 34 -56 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 34 -37 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 21 -52 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 21 -52 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 22 -50 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 22 -50 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 24 -42 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 24 -42 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 25 -43 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 25 -43 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 26 -44 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 26 -44 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 29 -56 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 29 -56 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 30 -58 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 30 -58 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 32 -30 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 32 -30 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 22 -49 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 22 -49 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 23 -50 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -50 208 23 -50 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 23 -48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 23 -48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -50 186 14 -43 199 19 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 20 -28 199 29 minecraft:stone
execute if score #zs room matches 6 run fill -49 186 15 -44 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -49 187 15 -44 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -49 189 15 -44 201 18 minecraft:air
execute if score #zs room matches 7 run fill -32 186 21 -29 186 28 minecraft:dirt
execute if score #zs room matches 7 run fill -32 187 21 -29 188 28 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -32 189 21 -29 201 28 minecraft:air
execute if score #zs room matches 7 positioned -51 201 18 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -43 202 31 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned -59 201 16 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -54 201 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -45 201 35 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -43 201 36 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 7 positioned -34 201 23 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -43 201 17 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned -35 201 30 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -40 201 24 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned -23 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -58 203 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -22 201 26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -27 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -46 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -35 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -51 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -48 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -45 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -56 203 29 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -28 201 34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -33 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -41 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -56 201 36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -30 201 26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -46 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -44 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -46 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -54 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -58 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -30 202 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -49 209 22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -49 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -55 201 14 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned -37 201 27 run function rlk:room/prop/p_oak_big
return 8
