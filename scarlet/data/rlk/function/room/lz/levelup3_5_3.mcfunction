# 구역 건설 (levelup3_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -56 200 1 -52 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -44 200 2 -42 200 5 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -59 200 22 -58 200 23 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -45 200 17 -42 200 19 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 210 2 -60 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 204 0 -60 207 1 minecraft:tuff
execute if score #zs room matches 3 run fill -60 209 10 -60 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 202 13 -60 204 17 minecraft:tuff
execute if score #zs room matches 3 run fill -41 202 2 -41 205 4 minecraft:andesite
execute if score #zs room matches 3 run fill -41 201 12 -41 202 14 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -41 201 10 -41 201 11 minecraft:tuff
execute if score #zs room matches 3 run fill -45 210 0 -43 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -59 210 0 -59 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 202 33 -60 202 35 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 205 20 -60 208 24 minecraft:andesite
execute if score #zs room matches 3 run fill -60 202 31 -60 205 36 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 201 36 -41 203 38 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 209 28 -41 210 33 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -41 203 27 -41 204 28 minecraft:cobblestone
execute if score #zs room matches 3 run fill -57 202 39 -54 204 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -45 209 39 -42 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -55 203 39 -54 206 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 8 -59 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 33 -58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 34 -59 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 34 -49 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 35 -48 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 37 -48 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 35 -51 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 35 -51 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 37 -58 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -58 202 37 -58 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 24 -58 207 25 minecraft:andesite
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 26 -58 207 28 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 12 -54 186 14 minecraft:dirt
execute if score #zs room matches 5 run fill -59 187 12 -54 188 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:dirt
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:dirt
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 positioned -43 201 21 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned -56 202 6 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -43 201 17 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned -56 201 15 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned -46 201 9 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned -57 202 33 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -59 201 1 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -46 201 15 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned -56 201 12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -46 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -51 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 203 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 202 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -47 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -48 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 201 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -50 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -55 202 9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -58 203 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -58 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -59 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -59 209 24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 25 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 27 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 24 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -48 201 25 run function rlk:room/prop/p_oak
return 7
