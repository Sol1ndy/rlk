# 구역 건설 (normal20_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 3 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 3 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 5 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -10 200 54 -7 200 56 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -45 200 55 -41 200 58 minecraft:gravel
execute if score #zs room matches 5 run fill -56 200 51 -55 200 54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 45 -32 200 47 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -53 200 45 -50 200 47 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 200 50 -32 200 53 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -11 200 48 -9 200 51 minecraft:gravel
execute if score #zs room matches 5 run fill -37 200 51 -35 200 52 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -33 200 45 -30 200 47 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 201 41 -60 201 46 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 47 -60 210 48 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 203 52 -60 203 56 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 51 -60 210 56 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 49 -60 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -45 209 40 -42 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 209 40 -58 210 40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -56 203 40 -54 204 40 minecraft:granite
execute if score #zs room matches 5 run fill -46 210 40 -45 210 40 minecraft:tuff
execute if score #zs room matches 5 run fill -57 207 59 -52 207 59 minecraft:andesite
execute if score #zs room matches 5 run fill -57 208 59 -53 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -51 204 59 -49 205 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 24 -40 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 202 32 -40 203 35 minecraft:tuff
execute if score #zs room matches 5 run fill -40 207 32 -40 210 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 210 20 -40 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 205 20 -40 205 22 minecraft:andesite
execute if score #zs room matches 5 run fill -40 205 22 -40 205 23 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 209 28 -21 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 206 32 -21 208 37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 207 36 -21 209 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 201 25 -21 203 30 minecraft:andesite
execute if score #zs room matches 5 run fill -24 210 20 -21 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -31 206 20 -31 209 20 minecraft:andesite
execute if score #zs room matches 5 run fill -29 207 20 -26 207 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -31 206 20 -31 209 20 minecraft:andesite
execute if score #zs room matches 5 run fill -31 210 20 -26 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 201 59 -26 202 59 minecraft:andesite
execute if score #zs room matches 5 run fill -30 209 59 -25 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 59 -38 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 201 59 -30 202 59 minecraft:granite
execute if score #zs room matches 5 run fill -27 206 59 -23 209 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -25 202 59 -24 202 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 210 51 -1 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 46 -1 205 47 minecraft:andesite
execute if score #zs room matches 5 run fill -1 210 52 -1 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 204 41 -1 207 42 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 204 47 -1 204 48 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 210 45 -1 210 49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -18 210 40 -18 210 40 minecraft:tuff
execute if score #zs room matches 5 run fill -6 205 40 -6 208 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 207 40 -17 208 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 40 -15 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 203 59 -7 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 205 59 -14 206 59 minecraft:tuff
execute if score #zs room matches 5 run fill -11 202 59 -8 205 59 minecraft:granite
execute if score #zs room matches 5 run fill -8 202 59 -8 203 59 minecraft:andesite
execute if score #zs room matches 5 run fill -10 209 59 -5 209 59 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 5 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill -24 201 24 -24 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 25 -23 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 26 -25 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 30 -25 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 31 -25 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -23 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 36 -25 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 37 -26 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 38 -27 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 40 -29 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 41 -20 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 41 -11 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 42 -29 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 42 -8 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 43 -26 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 44 -25 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 44 -9 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 45 -21 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 46 -10 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 48 -16 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 50 -48 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 50 -17 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 51 -52 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 51 -48 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 52 -18 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 58 -49 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 36 -23 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 36 -23 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 37 -25 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 37 -25 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 38 -26 201 42 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 38 -26 202 42 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 41 -21 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 41 -21 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 41 -8 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 41 -8 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 42 -9 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 42 -9 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 43 -22 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 43 -22 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 44 -10 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 44 -10 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 51 -49 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 51 -49 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 58 -51 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 58 -51 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 38 -23 202 42 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 38 -23 203 42 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 40 -21 202 40 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 40 -21 203 40 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 41 -22 202 42 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 41 -22 203 42 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 29 -34 207 29 minecraft:andesite
execute if score #zs room matches 5 run fill -35 208 29 -34 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 34 -22 207 39 minecraft:andesite
execute if score #zs room matches 5 run fill -22 208 34 -22 208 39 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 57 -19 207 57 minecraft:andesite
execute if score #zs room matches 5 run fill -20 208 57 -19 208 57 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 30 -34 207 30 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 30 -34 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 31 -35 207 31 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 31 -35 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 57 -17 207 58 minecraft:stone
execute if score #zs room matches 5 run fill -18 208 57 -17 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 58 -19 207 58 minecraft:stone
execute if score #zs room matches 5 run fill -20 208 58 -19 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill -46 186 40 -42 199 51 minecraft:stone
execute if score #zs room matches 5 run fill -60 186 42 -52 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -50 186 42 -45 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -43 186 42 -40 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -46 186 53 -42 199 59 minecraft:stone
execute if score #zs room matches 6 run fill -45 186 41 -43 186 50 minecraft:dirt
execute if score #zs room matches 7 run fill -45 187 41 -43 188 50 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 9 run fill -59 186 43 -53 186 47 minecraft:dirt
execute if score #zs room matches 9 run fill -59 187 43 -53 188 47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 10 run fill -49 186 43 -46 186 47 minecraft:dirt
execute if score #zs room matches 10 run fill -49 187 43 -46 188 47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 10 run fill -42 186 43 -41 186 47 minecraft:dirt
execute if score #zs room matches 10 run fill -42 187 43 -41 188 47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 10 run fill -45 186 54 -43 186 58 minecraft:dirt
execute if score #zs room matches 10 run fill -45 187 54 -43 188 58 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 10 positioned -22 201 25 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -10 201 52 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned -51 203 53 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned -56 202 50 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -31 201 55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -37 201 33 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned -13 201 51 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -19 201 45 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -35 201 35 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -39 201 27 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -19 201 41 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 10 positioned -16 201 50 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -25 202 30 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned -28 202 45 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned -24 202 46 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -38 201 53 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -57 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 201 57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -42 201 55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -32 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 203 43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -52 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 203 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -9 202 47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -31 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -37 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -19 201 55 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -51 201 41 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -19 202 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 203 42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -43 201 41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -31 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -42 201 45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -49 201 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -30 201 44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -28 201 49 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -23 203 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -31 202 40 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -35 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -31 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -28 202 29 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -17 202 50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -50 203 56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -7 201 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -34 201 52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -28 202 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -58 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -36 209 31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -35 209 29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 209 34 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 209 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -20 209 58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -19 209 57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -19 209 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 209 57 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 209 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -17 209 57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -55 201 54 run function rlk:room/prop/p_birch
return 11
