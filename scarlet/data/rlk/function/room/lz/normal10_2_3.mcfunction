# 구역 건설 (normal10_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 2 -15 200 4 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -57 200 14 -53 200 17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -28 200 11 -26 200 14 minecraft:gravel
execute if score #zs room matches 4 run fill -60 205 11 -60 207 16 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 201 16 -60 204 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 205 10 -60 205 13 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 3 -60 204 3 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 14 -60 210 18 minecraft:granite
execute if score #zs room matches 4 run fill -45 207 0 -43 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -48 205 0 -46 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -55 210 0 -53 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -59 207 0 -58 209 0 minecraft:andesite
execute if score #zs room matches 4 run fill -56 202 0 -53 205 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -45 201 19 -43 201 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 206 19 -47 208 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -55 205 19 -52 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill -50 208 19 -48 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -36 210 0 -34 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill -26 205 0 -21 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 204 0 -26 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 0 -40 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -23 206 0 -21 207 0 minecraft:andesite
execute if score #zs room matches 4 run fill -29 210 19 -27 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -34 201 19 -33 201 19 minecraft:andesite
execute if score #zs room matches 4 run fill -26 207 19 -26 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill -30 205 19 -30 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 207 2 -1 210 6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 207 9 -1 207 9 minecraft:tuff
execute if score #zs room matches 4 run fill -1 204 3 -1 206 8 minecraft:andesite
execute if score #zs room matches 4 run fill -1 205 8 -1 208 10 minecraft:andesite
execute if score #zs room matches 4 run fill -6 208 0 -1 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 0 -19 201 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 203 0 -9 204 0 minecraft:granite
execute if score #zs room matches 4 run fill -12 205 0 -11 205 0 minecraft:andesite
execute if score #zs room matches 4 run fill -11 205 0 -7 208 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 204 19 -7 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 207 19 -7 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill -16 202 19 -12 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 207 19 -12 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -40 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -49 201 1 -48 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 1 -36 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 2 -35 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 5 -46 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 7 -44 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 8 -43 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 8 -37 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 9 -38 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 10 -50 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 12 -52 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 12 -16 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -17 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 14 -46 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 14 -18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 14 -8 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 15 -12 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 16 -47 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -19 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 16 -7 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 17 -47 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 17 -9 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 18 -53 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 18 -48 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 18 -12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 1 -44 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 1 -44 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 1 -37 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 1 -37 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 2 -43 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 2 -43 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 2 -36 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 2 -36 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 3 -47 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 3 -47 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 3 -44 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 3 -44 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -37 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 7 -37 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 8 -38 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 8 -38 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 12 -50 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 12 -50 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 15 -47 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 15 -47 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 17 -48 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 17 -48 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 18 -52 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 18 -52 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 18 -49 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 18 -49 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 2 -38 202 6 minecraft:dirt
execute if score #zs room matches 5 run fill -42 203 2 -38 203 6 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 14 -48 202 14 minecraft:dirt
execute if score #zs room matches 5 run fill -49 203 14 -48 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 15 -10 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill -10 203 15 -10 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 14 -47 202 14 minecraft:stone
execute if score #zs room matches 5 run fill -47 203 14 -47 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 15 -11 202 15 minecraft:stone
execute if score #zs room matches 5 run fill -11 203 15 -11 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 15 -9 202 15 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 15 -9 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 7 -49 203 7 minecraft:andesite
execute if score #zs room matches 5 run fill -49 204 7 -49 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 7 -45 203 7 minecraft:andesite
execute if score #zs room matches 5 run fill -45 204 7 -45 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 10 -46 203 13 minecraft:andesite
execute if score #zs room matches 5 run fill -48 204 10 -46 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 11 -10 203 11 minecraft:andesite
execute if score #zs room matches 5 run fill -15 204 11 -10 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 7 -46 203 9 minecraft:stone
execute if score #zs room matches 5 run fill -48 204 7 -46 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 8 -49 203 13 minecraft:stone
execute if score #zs room matches 5 run fill -49 204 8 -49 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 8 -45 203 13 minecraft:stone
execute if score #zs room matches 5 run fill -45 204 8 -45 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 11 -9 203 14 minecraft:stone
execute if score #zs room matches 5 run fill -9 204 11 -9 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 12 -10 203 14 minecraft:stone
execute if score #zs room matches 5 run fill -15 204 12 -10 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 12 -36 205 13 minecraft:andesite
execute if score #zs room matches 5 run fill -36 206 12 -36 206 13 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 12 -37 205 13 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 12 -37 206 13 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 18 -14 206 18 minecraft:andesite
execute if score #zs room matches 5 run fill -15 207 18 -14 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 18 -16 206 18 minecraft:stone
execute if score #zs room matches 5 run fill -16 207 18 -16 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 3 -46 207 4 minecraft:andesite
execute if score #zs room matches 5 run fill -46 208 3 -46 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 4 -54 207 4 minecraft:andesite
execute if score #zs room matches 5 run fill -54 208 4 -54 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 6 -36 207 6 minecraft:andesite
execute if score #zs room matches 5 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -12 207 8 minecraft:andesite
execute if score #zs room matches 5 run fill -12 208 8 -12 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 1 -40 207 1 minecraft:stone
execute if score #zs room matches 5 run fill -43 208 1 -40 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 3 -55 207 5 minecraft:stone
execute if score #zs room matches 5 run fill -55 208 3 -55 208 5 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 3 -45 207 4 minecraft:stone
execute if score #zs room matches 5 run fill -45 208 3 -45 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 4 -56 207 4 minecraft:stone
execute if score #zs room matches 5 run fill -56 208 4 -56 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 5 -36 207 5 minecraft:stone
execute if score #zs room matches 5 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 6 -37 207 6 minecraft:stone
execute if score #zs room matches 5 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 7 -12 207 7 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 7 -12 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 8 -13 207 8 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 8 -13 208 8 minecraft:podzol
execute if score #zs room matches 5 positioned -38 201 16 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -57 201 11 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -41 201 14 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -21 201 1 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -59 201 16 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned -42 204 4 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -39 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -14 205 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -2 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -35 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -4 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -21 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -52 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -8 202 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -59 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -8 201 13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -47 205 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -19 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -38 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -44 203 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -59 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -3 201 9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -12 201 5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -6 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -15 205 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock -56 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -55 209 3 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -55 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -54 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -46 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -45 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -40 209 1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -37 209 6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 207 12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 207 13 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 207 13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -16 208 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -15 208 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -14 208 18 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -13 209 7 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -13 209 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -20 201 9 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -25 201 9 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 6 positioned -24 201 7 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 6 positioned -22 201 13 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -57 201 14 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -25 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 8 run function rlk:room/prop/p_grass
return 6
