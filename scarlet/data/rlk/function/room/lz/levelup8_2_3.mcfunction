# 구역 건설 (levelup8_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -28 200 13 -27 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill -29 200 9 -26 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -26 200 6 -24 200 8 minecraft:gravel
execute if score #zs room matches 3 run fill -60 205 0 -60 207 2 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 210 3 -60 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 202 4 -60 204 8 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 202 9 -60 202 10 minecraft:cobblestone
execute if score #zs room matches 3 run fill -46 210 0 -46 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 210 0 -46 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -52 202 0 -49 202 0 minecraft:tuff
execute if score #zs room matches 3 run fill -49 202 0 -49 204 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -48 209 0 -46 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 206 0 -41 208 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -59 207 19 -56 209 19 minecraft:andesite
execute if score #zs room matches 3 run fill -46 209 19 -41 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 19 -59 210 19 minecraft:granite
execute if score #zs room matches 3 run fill -48 210 19 -48 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 209 19 -57 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 203 9 -21 204 13 minecraft:andesite
execute if score #zs room matches 3 run fill -21 205 15 -21 208 18 minecraft:tuff
execute if score #zs room matches 3 run fill -21 205 9 -21 208 12 minecraft:andesite
execute if score #zs room matches 3 run fill -21 208 14 -21 210 16 minecraft:andesite
execute if score #zs room matches 3 run fill -21 204 0 -21 204 4 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 203 12 -21 205 13 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -36 208 0 -31 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -29 202 0 -26 204 0 minecraft:andesite
execute if score #zs room matches 3 run fill -28 209 0 -28 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -23 202 0 -22 205 0 minecraft:andesite
execute if score #zs room matches 3 run fill -33 206 19 -29 208 19 minecraft:tuff
execute if score #zs room matches 3 run fill -39 202 19 -37 204 19 minecraft:granite
execute if score #zs room matches 3 run fill -33 205 19 -30 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 207 19 -21 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -44 201 1 -43 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 1 -37 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 2 -44 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 2 -37 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 3 -37 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 5 -38 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 6 -30 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 7 -35 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 7 -30 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 9 -31 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -32 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 12 -45 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 14 -47 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 14 -45 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 15 -42 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 15 -36 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 16 -41 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 16 -36 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 17 -42 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 18 -48 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 1 -40 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 1 -40 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 2 -43 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 2 -43 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 2 -39 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 2 -39 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 3 -38 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 3 -38 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 7 -32 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 7 -32 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 8 -32 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 8 -32 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 14 -46 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 14 -46 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 15 -45 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -45 202 15 -45 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 16 -43 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 16 -43 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 16 -37 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -40 202 16 -37 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 17 -40 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 17 -40 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 17 -37 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 17 -37 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 18 -47 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 18 -47 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 18 -41 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 18 -41 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 17 -38 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -39 203 17 -38 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 18 -40 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -40 203 18 -40 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 8 -59 207 8 minecraft:andesite
execute if score #zs room matches 4 run fill -59 208 8 -59 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 3 -59 207 7 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 3 -59 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 207 9 minecraft:stone
execute if score #zs room matches 4 run fill -34 208 8 -33 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill -55 186 8 -49 199 16 minecraft:stone
execute if score #zs room matches 5 run fill -60 186 13 -54 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -55 186 15 -53 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 9 -50 186 15 minecraft:dirt
execute if score #zs room matches 5 run fill -54 187 9 -50 188 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -54 189 9 -50 201 15 minecraft:air
execute if score #zs room matches 6 run fill -59 186 14 -55 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -59 187 14 -55 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -59 189 14 -55 201 18 minecraft:air
execute if score #zs room matches 6 run fill -54 186 16 -54 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -54 187 16 -54 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -54 189 16 -54 201 18 minecraft:air
execute if score #zs room matches 6 positioned -27 201 11 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned -31 201 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -53 201 16 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned -41 203 1 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -54 201 6 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -47 201 8 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -32 201 14 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned -30 201 9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -39 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -56 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -41 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -55 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -28 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -35 201 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -54 201 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -57 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -30 201 1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -29 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -41 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -25 201 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -47 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -59 209 3 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 209 6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 209 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -25 201 16 run function rlk:room/prop/p_birch
return 7
