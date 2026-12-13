# 구역 건설 (levelup6_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -41 58 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 33 200 -55 34 200 -53 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 -57 45 200 -55 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 39 200 -55 42 200 -54 minecraft:gravel
execute if score #zs room matches 4 run fill 37 200 -57 39 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 51 200 -57 53 200 -54 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 200 -59 56 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 44 200 -59 48 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 206 -52 20 208 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 -48 20 208 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 20 208 -51 20 210 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 29 209 -60 31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 37 201 -60 37 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 206 -60 22 208 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 20 203 -60 23 204 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 31 210 -60 35 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 -37 20 207 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -31 20 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 -24 20 209 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 20 209 -34 20 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 206 -23 39 209 -22 minecraft:andesite
execute if score #zs room matches 4 run fill 39 201 -30 39 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 39 206 -28 39 208 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 26 204 -21 31 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 209 -21 36 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -47 59 202 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -52 59 210 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -56 59 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -47 59 201 -43 minecraft:tuff
execute if score #zs room matches 4 run fill 59 207 -48 59 209 -45 minecraft:andesite
execute if score #zs room matches 4 run fill 43 209 -60 46 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 47 206 -60 52 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 201 -60 46 202 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 50 201 -60 52 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 42 206 -41 45 206 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 210 -41 44 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 45 204 -41 46 204 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 42 201 -41 43 201 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 23 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -56 28 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -51 36 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -51 58 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -50 35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -50 39 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -50 51 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -50 58 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -49 39 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -48 40 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -48 53 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -47 53 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -46 41 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -46 58 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -45 40 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -45 56 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -44 32 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -43 27 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -43 37 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -43 39 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -42 24 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -42 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -42 38 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -41 22 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -41 30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -40 23 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -40 29 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -39 21 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -36 23 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -36 29 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -35 28 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -34 27 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -33 27 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -28 23 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -26 23 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -50 36 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -50 36 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -49 38 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -49 38 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -48 39 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -48 39 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -47 39 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 -47 39 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -46 40 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -46 40 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -45 35 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 35 202 -45 35 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -45 58 201 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 -45 58 202 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -44 34 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -44 34 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -44 38 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -44 38 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -43 38 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -43 38 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -41 27 201 -38 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 -41 27 202 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -40 24 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -40 24 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -40 28 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 -40 28 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -39 23 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 -39 23 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -39 29 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 -39 29 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -37 27 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 -37 27 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -35 26 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 -35 26 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -26 22 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -26 22 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -48 37 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 37 203 -48 37 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -47 38 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 38 203 -47 38 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -45 36 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill 36 203 -45 36 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -57 32 206 -57 minecraft:andesite
execute if score #zs room matches 4 run fill 32 207 -57 32 207 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -57 33 206 -56 minecraft:stone
execute if score #zs room matches 4 run fill 33 207 -57 33 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -56 32 206 -56 minecraft:stone
execute if score #zs room matches 4 run fill 32 207 -56 32 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -50 53 207 -49 minecraft:andesite
execute if score #zs room matches 4 run fill 52 208 -50 53 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -31 23 207 -30 minecraft:andesite
execute if score #zs room matches 4 run fill 23 208 -31 23 208 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -37 26 207 -36 minecraft:stone
execute if score #zs room matches 4 run fill 25 208 -37 26 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -36 24 207 -35 minecraft:stone
execute if score #zs room matches 4 run fill 24 208 -36 24 208 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -35 25 207 -35 minecraft:stone
execute if score #zs room matches 4 run fill 25 208 -35 25 208 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -32 25 207 -31 minecraft:stone
execute if score #zs room matches 4 run fill 24 208 -32 25 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -30 24 207 -30 minecraft:stone
execute if score #zs room matches 4 run fill 24 208 -30 24 208 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 39 186 -57 48 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 50 186 -57 59 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 41 186 -54 46 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -41 36 199 -34 minecraft:stone
execute if score #zs room matches 7 run fill 32 186 -32 36 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -56 47 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 40 187 -56 47 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 189 -56 47 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 51 186 -56 58 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 51 187 -56 58 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 51 189 -56 58 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 42 186 -53 45 186 -51 minecraft:dirt
execute if score #zs room matches 8 run fill 42 187 -53 45 188 -51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 42 189 -53 45 201 -51 minecraft:air
execute if score #zs room matches 9 run fill 33 186 -40 35 186 -35 minecraft:dirt
execute if score #zs room matches 9 run fill 33 187 -40 35 188 -35 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 33 189 -40 35 201 -35 minecraft:air
execute if score #zs room matches 9 run fill 33 186 -31 35 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill 33 187 -31 35 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 33 189 -31 35 201 -22 minecraft:air
execute if score #zs room matches 9 positioned 21 201 -34 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned 54 201 -57 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned 24 201 -24 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 25 202 -42 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 27 201 -30 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 57 203 -44 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 32 201 -37 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned 49 201 -48 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 57 202 -48 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 37 201 -52 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned 22 202 -40 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 22 201 -47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 25 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 43 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 23 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 21 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 23 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 51 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 35 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 55 201 -58 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 52 201 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 47 201 -53 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 21 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 25 202 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 23 202 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 24 201 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 28 202 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 36 203 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 48 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 29 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 33 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 40 201 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 38 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 38 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock 23 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 23 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 24 209 -32 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -32 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 26 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 26 209 -36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 32 208 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 33 208 -57 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 53 209 -49 minecraft:azalea_leaves[persistent=true] keep
return 10
