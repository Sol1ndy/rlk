# 구역 건설 (boss5_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -41 200 6 -38 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -51 200 26 -49 200 27 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 200 1 -37 200 2 minecraft:gravel
execute if score #zs room matches 5 run fill -41 200 15 -38 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 200 32 -35 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill -60 209 5 -60 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 10 -60 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 207 14 -60 207 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 206 8 -60 206 9 minecraft:moss_block
execute if score #zs room matches 5 run fill -54 205 0 -50 206 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -51 201 0 -49 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill -56 204 0 -56 206 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -59 203 0 -58 206 0 minecraft:tuff
execute if score #zs room matches 5 run fill -56 210 0 -52 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 22 -60 210 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 28 -60 209 33 minecraft:tuff
execute if score #zs room matches 5 run fill -60 208 39 -60 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 204 39 -59 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 39 -59 202 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -49 205 39 -48 206 39 minecraft:andesite
execute if score #zs room matches 5 run fill -45 207 39 -45 207 39 minecraft:andesite
execute if score #zs room matches 5 run fill -53 210 39 -50 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -45 204 39 -42 205 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 203 14 -21 206 17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 204 9 -21 207 11 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 2 -21 204 5 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 14 -21 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 15 -21 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 14 -21 210 17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -30 201 0 -29 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 209 0 -35 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -26 208 0 -22 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -38 209 0 -34 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 203 23 -21 206 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 209 28 -21 210 32 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 25 -21 210 30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 208 24 -21 210 29 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 205 32 -21 208 36 minecraft:tuff
execute if score #zs room matches 5 run fill -31 206 39 -28 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 205 39 -24 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill -33 206 39 -30 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill -27 204 39 -22 204 39 minecraft:andesite
execute if score #zs room matches 5 run fill -32 205 39 -28 205 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 positioned -49 201 32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -57 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -45 201 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -56 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -57 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -43 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -39 201 25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -44 201 36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -46 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -42 201 37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -46 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -58 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -54 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -25 201 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -40 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -34 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -42 201 2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -46 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -23 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -58 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -52 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -25 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -33 201 34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -57 201 18 run function rlk:room/prop/p_grass
return 6
