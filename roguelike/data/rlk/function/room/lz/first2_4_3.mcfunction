# 구역 건설 (first2_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -41 215 -41 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -59 -42 215 -41 minecraft:air
execute if score #zs room matches 3 run fill -59 214 -59 -42 214 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -60 201 -40 -41 215 -21 minecraft:stone
execute if score #zs room matches 6 run fill -59 201 -40 -42 215 -22 minecraft:air
execute if score #zs room matches 7 run fill -59 214 -40 -42 214 -22 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -51 205 -43 -50 205 -41 minecraft:moss_block
execute if score #zs room matches 9 run fill -46 205 -38 -45 205 -36 minecraft:coarse_dirt
execute if score #zs room matches 10 run fill -46 205 -43 -43 205 -40 minecraft:coarse_dirt
execute if score #zs room matches 11 run fill -45 205 -39 -43 205 -37 minecraft:coarse_dirt
execute if score #zs room matches 12 run fill -55 205 -50 -51 205 -49 minecraft:moss_block
execute if score #zs room matches 13 run fill -59 205 -36 -57 205 -34 minecraft:rooted_dirt
execute if score #zs room matches 14 run fill -55 205 -52 -54 205 -50 minecraft:gravel
execute if score #zs room matches 14 run fill -60 208 -46 -60 208 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -60 214 -48 -60 215 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -60 206 -49 -60 207 -45 minecraft:granite
execute if score #zs room matches 14 run fill -41 207 -59 -41 207 -54 minecraft:tuff
execute if score #zs room matches 14 run fill -41 203 -59 -41 206 -55 minecraft:andesite
execute if score #zs room matches 14 run fill -41 210 -45 -41 212 -44 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -50 215 -60 -46 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -56 204 -60 -54 205 -60 minecraft:cobblestone
execute if score #zs room matches 14 run fill -47 214 -60 -43 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -60 215 -36 -60 215 -35 minecraft:andesite
execute if score #zs room matches 14 run fill -60 212 -26 -60 212 -21 minecraft:moss_block
execute if score #zs room matches 14 run fill -60 215 -36 -60 215 -32 minecraft:andesite
execute if score #zs room matches 14 run fill -60 209 -35 -60 210 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -60 203 -40 -60 203 -37 minecraft:andesite
execute if score #zs room matches 14 run fill -60 210 -34 -60 210 -32 minecraft:andesite
execute if score #zs room matches 14 run fill -41 205 -28 -41 206 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 14 run fill -41 215 -36 -41 215 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -41 214 -24 -41 215 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -41 206 -28 -41 206 -25 minecraft:moss_block
execute if score #zs room matches 14 run fill -41 214 -32 -41 215 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 14 run fill -41 205 -34 -41 208 -29 minecraft:moss_block
execute if score #zs room matches 14 run fill -53 215 -21 -50 215 -21 minecraft:moss_block
execute if score #zs room matches 14 run fill -54 212 -21 -51 213 -21 minecraft:moss_block
execute if score #zs room matches 14 run fill -55 204 -21 -52 206 -21 minecraft:cobblestone
execute if score #zs room matches 14 run fill -51 201 -59 -42 204 -56 minecraft:dirt
execute if score #zs room matches 14 run fill -51 205 -59 -42 205 -56 minecraft:podzol
execute if score #zs room matches 14 run fill -51 201 -55 -44 204 -53 minecraft:dirt
execute if score #zs room matches 14 run fill -51 205 -55 -44 205 -53 minecraft:podzol
execute if score #zs room matches 14 run fill -59 201 -54 -58 204 -29 minecraft:dirt
execute if score #zs room matches 14 run fill -59 205 -54 -58 205 -29 minecraft:podzol
execute if score #zs room matches 14 run fill -52 201 -54 -52 204 -35 minecraft:dirt
execute if score #zs room matches 14 run fill -52 205 -54 -52 205 -35 minecraft:podzol
execute if score #zs room matches 14 run fill -57 201 -53 -53 204 -35 minecraft:dirt
execute if score #zs room matches 15 run fill -57 205 -53 -53 205 -35 minecraft:podzol
execute if score #zs room matches 16 run fill -51 201 -52 -47 204 -32 minecraft:dirt
execute if score #zs room matches 17 run fill -51 205 -52 -47 205 -32 minecraft:podzol
execute if score #zs room matches 18 run fill -46 201 -48 -46 204 -22 minecraft:dirt
execute if score #zs room matches 19 run fill -46 205 -48 -46 205 -22 minecraft:podzol
execute if score #zs room matches 20 run fill -45 201 -47 -45 204 -22 minecraft:dirt
execute if score #zs room matches 21 run fill -45 205 -47 -45 205 -22 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 -46 -44 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -44 205 -46 -44 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -43 201 -45 -42 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -43 205 -45 -42 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -57 201 -34 -55 204 -32 minecraft:dirt
execute if score #zs room matches 23 run fill -57 205 -34 -55 205 -32 minecraft:podzol
execute if score #zs room matches 23 run fill -57 201 -31 -56 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill -57 205 -31 -56 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill -49 201 -31 -47 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -49 205 -31 -47 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -59 201 -28 -59 204 -28 minecraft:dirt
execute if score #zs room matches 23 run fill -59 205 -28 -59 205 -28 minecraft:podzol
execute if score #zs room matches 23 run fill -51 201 -25 -50 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -51 205 -25 -50 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -52 201 -23 -52 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -52 205 -23 -52 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -59 201 -22 -59 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -59 205 -22 -59 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -53 201 -22 -53 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -53 205 -22 -53 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -52 201 -59 -52 205 -55 minecraft:dirt
execute if score #zs room matches 23 run fill -52 206 -59 -52 206 -55 minecraft:podzol
execute if score #zs room matches 23 run fill -59 201 -56 -59 205 -55 minecraft:dirt
execute if score #zs room matches 23 run fill -59 206 -56 -59 206 -55 minecraft:podzol
execute if score #zs room matches 23 run fill -58 201 -55 -58 205 -55 minecraft:dirt
execute if score #zs room matches 23 run fill -58 206 -55 -58 206 -55 minecraft:podzol
execute if score #zs room matches 23 run fill -43 201 -55 -42 205 -55 minecraft:dirt
execute if score #zs room matches 23 run fill -43 206 -55 -42 206 -55 minecraft:podzol
execute if score #zs room matches 23 run fill -57 201 -54 -53 205 -54 minecraft:dirt
execute if score #zs room matches 23 run fill -57 206 -54 -53 206 -54 minecraft:podzol
execute if score #zs room matches 23 run fill -43 201 -54 -43 205 -53 minecraft:dirt
execute if score #zs room matches 23 run fill -43 206 -54 -43 206 -53 minecraft:podzol
execute if score #zs room matches 23 run fill -46 201 -52 -44 205 -52 minecraft:dirt
execute if score #zs room matches 23 run fill -46 206 -52 -44 206 -52 minecraft:podzol
execute if score #zs room matches 23 run fill -46 201 -51 -46 205 -49 minecraft:dirt
execute if score #zs room matches 23 run fill -46 206 -51 -46 206 -49 minecraft:podzol
execute if score #zs room matches 23 run fill -45 201 -49 -45 205 -48 minecraft:dirt
execute if score #zs room matches 23 run fill -45 206 -49 -45 206 -48 minecraft:podzol
execute if score #zs room matches 23 run fill -44 201 -48 -44 205 -47 minecraft:dirt
execute if score #zs room matches 23 run fill -44 206 -48 -44 206 -47 minecraft:podzol
execute if score #zs room matches 23 run fill -54 201 -34 -52 205 -34 minecraft:dirt
execute if score #zs room matches 23 run fill -54 206 -34 -52 206 -34 minecraft:podzol
execute if score #zs room matches 23 run fill -57 201 -29 -56 205 -28 minecraft:dirt
execute if score #zs room matches 23 run fill -57 206 -29 -56 206 -28 minecraft:podzol
execute if score #zs room matches 23 run fill -58 201 -28 -58 205 -27 minecraft:dirt
execute if score #zs room matches 23 run fill -58 206 -28 -58 206 -27 minecraft:podzol
execute if score #zs room matches 23 run fill -59 201 -27 -59 205 -23 minecraft:dirt
execute if score #zs room matches 23 run fill -59 206 -27 -59 206 -23 minecraft:podzol
execute if score #zs room matches 23 run fill -53 201 -25 -52 205 -24 minecraft:dirt
execute if score #zs room matches 23 run fill -53 206 -25 -52 206 -24 minecraft:podzol
execute if score #zs room matches 23 run fill -58 201 -23 -58 205 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -58 206 -23 -58 206 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -54 201 -23 -53 205 -23 minecraft:dirt
execute if score #zs room matches 23 run fill -54 206 -23 -53 206 -23 minecraft:podzol
execute if score #zs room matches 23 run fill -57 201 -22 -54 205 -22 minecraft:dirt
execute if score #zs room matches 23 run fill -57 206 -22 -54 206 -22 minecraft:podzol
execute if score #zs room matches 23 run fill -59 201 -59 -58 206 -57 minecraft:dirt
execute if score #zs room matches 24 run fill -59 207 -59 -58 207 -57 minecraft:podzol
execute if score #zs room matches 24 run fill -53 201 -59 -53 206 -55 minecraft:dirt
execute if score #zs room matches 24 run fill -53 207 -59 -53 207 -55 minecraft:podzol
execute if score #zs room matches 24 run fill -58 201 -56 -54 206 -56 minecraft:dirt
execute if score #zs room matches 24 run fill -58 207 -56 -54 207 -56 minecraft:podzol
execute if score #zs room matches 24 run fill -57 201 -55 -54 206 -55 minecraft:dirt
execute if score #zs room matches 24 run fill -57 207 -55 -54 207 -55 minecraft:podzol
execute if score #zs room matches 24 run fill -42 201 -54 -42 206 -50 minecraft:dirt
execute if score #zs room matches 24 run fill -42 207 -54 -42 207 -50 minecraft:podzol
execute if score #zs room matches 24 run fill -43 201 -52 -43 206 -50 minecraft:dirt
execute if score #zs room matches 24 run fill -43 207 -52 -43 207 -50 minecraft:podzol
execute if score #zs room matches 24 run fill -45 201 -51 -44 206 -50 minecraft:dirt
execute if score #zs room matches 24 run fill -45 207 -51 -44 207 -50 minecraft:podzol
execute if score #zs room matches 24 run fill -44 201 -49 -44 206 -49 minecraft:dirt
execute if score #zs room matches 24 run fill -44 207 -49 -44 207 -49 minecraft:podzol
execute if score #zs room matches 24 run fill -53 201 -33 -53 206 -33 minecraft:dirt
execute if score #zs room matches 24 run fill -53 207 -33 -53 207 -33 minecraft:podzol
execute if score #zs room matches 24 run fill -57 201 -27 -56 206 -23 minecraft:dirt
execute if score #zs room matches 24 run fill -57 207 -27 -56 207 -23 minecraft:podzol
execute if score #zs room matches 24 run fill -58 201 -26 -58 206 -24 minecraft:dirt
execute if score #zs room matches 24 run fill -58 207 -26 -58 207 -24 minecraft:podzol
execute if score #zs room matches 24 run fill -55 201 -25 -54 206 -24 minecraft:dirt
execute if score #zs room matches 24 run fill -55 207 -25 -54 207 -24 minecraft:podzol
execute if score #zs room matches 24 run fill -55 201 -23 -55 206 -23 minecraft:dirt
execute if score #zs room matches 24 run fill -55 207 -23 -55 207 -23 minecraft:podzol
execute if score #zs room matches 24 run fill -54 201 -33 -54 206 -33 minecraft:stone
execute if score #zs room matches 24 run fill -54 207 -33 -54 207 -33 minecraft:podzol
execute if score #zs room matches 24 run fill -52 201 -33 -52 206 -33 minecraft:stone
execute if score #zs room matches 24 run fill -52 207 -33 -52 207 -33 minecraft:podzol
execute if score #zs room matches 24 run fill -57 201 -59 -54 207 -57 minecraft:dirt
execute if score #zs room matches 24 run fill -57 208 -59 -54 208 -57 minecraft:podzol
execute if score #zs room matches 24 run fill -53 201 -32 -53 207 -32 minecraft:dirt
execute if score #zs room matches 24 run fill -53 208 -32 -53 208 -32 minecraft:podzol
execute if score #zs room matches 24 run fill -54 201 -32 -54 207 -32 minecraft:stone
execute if score #zs room matches 24 run fill -54 208 -32 -54 208 -32 minecraft:podzol
execute if score #zs room matches 24 run fill -52 201 -32 -52 207 -32 minecraft:stone
execute if score #zs room matches 24 run fill -52 208 -32 -52 208 -32 minecraft:podzol
execute if score #zs room matches 24 run fill -55 201 -31 -55 208 -29 minecraft:andesite
execute if score #zs room matches 24 run fill -55 209 -31 -55 209 -29 minecraft:podzol
execute if score #zs room matches 24 run fill -51 201 -31 -50 208 -29 minecraft:andesite
execute if score #zs room matches 24 run fill -51 209 -31 -50 209 -29 minecraft:podzol
execute if score #zs room matches 24 run fill -55 201 -26 -50 208 -26 minecraft:andesite
execute if score #zs room matches 24 run fill -55 209 -26 -50 209 -26 minecraft:podzol
execute if score #zs room matches 24 run fill -54 201 -31 -52 208 -27 minecraft:stone
execute if score #zs room matches 24 run fill -54 209 -31 -52 209 -27 minecraft:podzol
execute if score #zs room matches 24 run fill -55 201 -28 -55 208 -27 minecraft:stone
execute if score #zs room matches 24 run fill -55 209 -28 -55 209 -27 minecraft:podzol
execute if score #zs room matches 24 run fill -51 201 -28 -50 208 -27 minecraft:stone
execute if score #zs room matches 24 run fill -51 209 -28 -50 209 -27 minecraft:podzol
execute if score #zs room matches 24 run fill -42 201 -49 -42 212 -49 minecraft:andesite
execute if score #zs room matches 24 run fill -42 213 -49 -42 213 -49 minecraft:podzol
execute if score #zs room matches 24 run fill -43 201 -46 -43 212 -46 minecraft:andesite
execute if score #zs room matches 24 run fill -43 213 -46 -43 213 -46 minecraft:podzol
execute if score #zs room matches 24 run fill -43 201 -49 -43 212 -47 minecraft:stone
execute if score #zs room matches 24 run fill -43 213 -49 -43 213 -47 minecraft:podzol
execute if score #zs room matches 24 run fill -42 201 -48 -42 212 -46 minecraft:stone
execute if score #zs room matches 24 run fill -42 213 -48 -42 213 -46 minecraft:podzol
execute if score #zs room matches 24 positioned -47 206 -57 run function rlk:room/prop/p_crates
execute if score #zs room matches 24 positioned -57 206 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -57 206 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned -43 206 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -48 206 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned -42 206 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -58 206 -41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned -56 206 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -54 206 -52 run function rlk:room/prop/p_litter
execute if score #zs room matches 24 positioned -52 210 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -51 206 -43 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 24 positioned -46 207 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned -57 206 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -45 206 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned -44 206 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned -55 206 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 run setblock -42 214 -47 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock -43 214 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock -42 214 -49 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock -43 214 -46 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock -43 214 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 25 positioned -55 210 -26 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 25 positioned -52 210 -29 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 25 positioned -52 206 -51 run function rlk:room/prop/p_oak
return 25
