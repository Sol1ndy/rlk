# 구역 건설 (levelup5_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -21 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -60 -1 210 -41 minecraft:stone
execute if score #zs room matches 6 run fill -20 201 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 7 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -26 200 -53 -24 200 -50 minecraft:moss_block
execute if score #zs room matches 9 run fill -18 200 -52 -16 200 -50 minecraft:rooted_dirt
execute if score #zs room matches 10 run fill -21 200 -54 -20 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 11 run fill -40 209 -51 -40 210 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill -40 209 -55 -40 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 13 run fill -40 204 -55 -40 205 -51 minecraft:andesite
execute if score #zs room matches 14 run fill -40 201 -47 -40 202 -42 minecraft:andesite
execute if score #zs room matches 14 run fill -39 208 -60 -35 210 -60 minecraft:moss_block
execute if score #zs room matches 14 run fill -29 203 -60 -29 206 -60 minecraft:tuff
execute if score #zs room matches 14 run fill -25 209 -60 -23 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -39 202 -60 -35 205 -60 minecraft:andesite
execute if score #zs room matches 14 run fill -29 209 -60 -26 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -32 209 -60 -28 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -39 209 -41 -39 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -35 209 -41 -33 210 -41 minecraft:tuff
execute if score #zs room matches 14 run fill -39 205 -41 -37 207 -41 minecraft:moss_block
execute if score #zs room matches 14 run fill -29 208 -41 -28 208 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -27 208 -41 -23 209 -41 minecraft:andesite
execute if score #zs room matches 14 run fill -28 209 -41 -23 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -1 201 -52 -1 201 -48 minecraft:tuff
execute if score #zs room matches 15 run fill -1 210 -50 -1 210 -48 minecraft:moss_block
execute if score #zs room matches 15 run fill -1 205 -46 -1 206 -46 minecraft:andesite
execute if score #zs room matches 15 run fill -1 207 -59 -1 208 -56 minecraft:andesite
execute if score #zs room matches 15 run fill -1 205 -58 -1 205 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -1 206 -47 -1 206 -45 minecraft:cobblestone
execute if score #zs room matches 15 run fill -14 205 -60 -11 208 -60 minecraft:andesite
execute if score #zs room matches 15 run fill -14 210 -60 -11 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -8 206 -60 -5 208 -60 minecraft:granite
execute if score #zs room matches 15 run fill -12 208 -41 -12 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -5 206 -41 -3 207 -41 minecraft:andesite
execute if score #zs room matches 15 run fill -11 202 -41 -11 202 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -16 208 -41 -11 210 -41 minecraft:tuff
execute if score #zs room matches 15 run fill -16 204 -41 -13 207 -41 minecraft:cobblestone
execute if score #zs room matches 15 run fill -12 201 -59 -8 201 -59 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -58 -12 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -58 -7 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -58 -2 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -14 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -57 -6 201 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -14 201 -56 -14 201 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -56 -6 201 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -53 -13 201 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -12 201 -52 -12 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -52 -8 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -51 -32 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -11 201 -51 -9 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -48 -32 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -47 -33 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -31 201 -47 -29 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -46 -34 201 -46 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -46 -28 201 -46 minecraft:podzol
execute if score #zs room matches 15 run fill -29 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 15 run fill -28 201 -44 -28 201 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -37 201 -43 -36 201 -43 minecraft:podzol
execute if score #zs room matches 15 run fill -27 201 -43 -27 201 -43 minecraft:podzol
execute if score #zs room matches 15 run fill -36 201 -42 -36 201 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -52 -32 201 -52 minecraft:andesite
execute if score #zs room matches 15 run fill -32 202 -52 -32 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -11 201 -58 -9 201 -52 minecraft:dirt
execute if score #zs room matches 15 run fill -11 202 -58 -9 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -12 201 -57 -12 201 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -12 202 -57 -12 202 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -57 -8 201 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -8 202 -57 -8 202 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -57 -2 201 -57 minecraft:dirt
execute if score #zs room matches 15 run fill -3 202 -57 -2 202 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -56 -13 201 -54 minecraft:dirt
execute if score #zs room matches 15 run fill -13 202 -56 -13 202 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -56 -7 201 -55 minecraft:dirt
execute if score #zs room matches 15 run fill -7 202 -56 -7 202 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -52 -33 201 -52 minecraft:dirt
execute if score #zs room matches 15 run fill -33 202 -52 -33 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -46 -31 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -33 202 -46 -31 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -45 -34 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -34 202 -45 -34 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -45 -30 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -30 202 -45 -30 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -44 -35 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -35 202 -44 -35 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -29 201 -44 -29 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -29 202 -44 -29 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -57 -4 201 -57 minecraft:stone
execute if score #zs room matches 15 run fill -4 202 -57 -4 202 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -52 -34 201 -52 minecraft:stone
execute if score #zs room matches 15 run fill -34 202 -52 -34 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -56 -4 202 -56 minecraft:andesite
execute if score #zs room matches 15 run fill -4 203 -56 -4 203 -56 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -56 -2 202 -56 minecraft:dirt
execute if score #zs room matches 15 run fill -3 203 -56 -2 203 -56 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -53 -33 202 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -33 203 -53 -33 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -53 -34 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -34 203 -53 -34 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -53 -32 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -32 203 -53 -32 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -57 -28 203 -57 minecraft:andesite
execute if score #zs room matches 15 run fill -35 204 -57 -28 204 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -56 -34 203 -55 minecraft:andesite
execute if score #zs room matches 15 run fill -35 204 -56 -34 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -56 -28 203 -55 minecraft:andesite
execute if score #zs room matches 15 run fill -30 204 -56 -28 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -55 -4 203 -55 minecraft:andesite
execute if score #zs room matches 15 run fill -4 204 -55 -4 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -55 -2 203 -55 minecraft:dirt
execute if score #zs room matches 15 run fill -3 204 -55 -2 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -56 -31 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -33 204 -56 -31 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -54 -34 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -35 204 -54 -34 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -54 -28 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -30 204 -54 -28 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -54 -5 204 -54 minecraft:andesite
execute if score #zs room matches 15 run fill -6 205 -54 -5 205 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -52 -7 204 -51 minecraft:andesite
execute if score #zs room matches 15 run fill -7 205 -52 -7 205 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -54 -2 204 -48 minecraft:dirt
execute if score #zs room matches 15 run fill -4 205 -54 -2 205 -48 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -53 -5 204 -48 minecraft:dirt
execute if score #zs room matches 15 run fill -6 205 -53 -5 205 -48 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -54 -7 204 -53 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -54 -7 205 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -50 -7 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -50 -7 205 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -47 -2 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -6 205 -47 -2 205 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -36 201 -46 -36 207 -44 minecraft:stone
execute if score #zs room matches 15 run fill -36 208 -46 -36 208 -44 minecraft:podzol
execute if score #zs room matches 15 run fill -37 201 -45 -37 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -37 208 -45 -37 208 -45 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -45 -35 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -35 208 -45 -35 208 -45 minecraft:podzol
execute if score #zs room matches 15 run setblock -4 201 -58 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 202 -57 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 203 -56 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 204 -55 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 201 -58 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 202 -57 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 203 -56 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 204 -55 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 201 -58 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 202 -57 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 203 -56 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 204 -55 minecraft:mossy_stone_brick_stairs[facing=south]
execute if score #zs room matches 15 positioned -36 201 -50 run function rlk:room/prop/p_hay
execute if score #zs room matches 15 positioned -28 202 -45 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 15 positioned -9 201 -44 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 15 positioned -15 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -35 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -9 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -9 203 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -15 201 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 15 positioned -23 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -5 206 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 15 positioned -23 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -14 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 15 positioned -17 201 -49 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 15 positioned -12 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 15 positioned -20 201 -51 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 15 positioned -4 206 -54 run function rlk:room/prop/p_litter
execute if score #zs room matches 15 positioned -31 203 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -5 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 15 positioned -16 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 15 positioned -18 201 -50 run function rlk:room/prop/p_litter
execute if score #zs room matches 15 run setblock -36 209 -44 minecraft:azalea_leaves[persistent=true] keep
return 16
