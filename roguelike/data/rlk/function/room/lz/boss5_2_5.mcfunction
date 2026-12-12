# 구역 건설 (boss5_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -44 200 13 -42 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -25 200 4 -23 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 200 15 -25 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -54 200 31 -50 200 33 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -49 200 18 -48 200 20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 24 -25 200 27 minecraft:moss_block
execute if score #zs room matches 5 run fill -47 200 21 -46 200 22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -29 200 28 -28 200 31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -25 200 32 -23 200 35 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -35 200 8 -33 200 10 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -46 200 12 -44 200 13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -42 200 27 -41 200 30 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 200 16 -29 200 19 minecraft:packed_mud
execute if score #zs room matches 5 run fill -33 200 30 -32 200 32 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -24 200 4 -23 200 7 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -60 201 2 -60 210 2 minecraft:jungle_log
execute if score #zs room matches 5 run fill -60 209 14 -60 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 5 -60 210 6 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 8 -60 206 8 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 3 -60 210 4 minecraft:stone
execute if score #zs room matches 5 run fill -54 204 0 -53 205 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 201 0 -47 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill -57 209 0 -57 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 209 0 -50 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 203 0 -55 203 0 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -45 207 0 -42 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 210 30 -60 210 31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 21 -60 209 21 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 23 -60 210 23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 206 39 -58 208 39 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -52 207 39 -47 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 209 39 -47 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 209 39 -48 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 208 39 -45 210 39 minecraft:stone
execute if score #zs room matches 5 run fill -21 209 1 -21 210 2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 5 -21 210 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 2 -21 210 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 8 -21 210 12 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 206 14 -21 206 17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 201 1 -21 203 6 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -24 209 0 -23 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 201 0 -26 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill -37 210 0 -35 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 22 -21 210 25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 29 -21 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 33 -21 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 203 35 -21 203 39 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 210 36 -21 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 209 39 -21 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 208 39 -35 208 39 minecraft:stone
execute if score #zs room matches 5 run fill -31 201 39 -31 210 39 minecraft:jungle_log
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
execute if score #zs room matches 5 positioned -44 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -55 201 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -38 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -26 201 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -52 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -26 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -32 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -48 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -26 201 6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -50 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -30 201 34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -44 201 22 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -39 201 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -42 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -41 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -29 201 31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -32 201 31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -39 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -35 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -26 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -33 201 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -58 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -59 201 23 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -24 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -55 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -53 201 4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -53 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -24 201 20 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -53 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -58 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -25 201 13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -37 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -28 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -47 201 29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -49 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -57 201 32 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -23 201 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -45 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -49 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -57 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -29 201 36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -45 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -24 201 7 run function rlk:room/prop/sf_flower
return 6
