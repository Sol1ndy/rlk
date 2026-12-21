# 구역 건설 (normal24_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -28 200 4 -26 200 5 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -44 200 3 -41 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -45 200 3 -44 200 5 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 200 14 -39 200 16 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -60 201 8 -60 204 12 minecraft:stone
execute if score #zs room matches 3 run fill -60 208 15 -60 208 19 minecraft:stone
execute if score #zs room matches 3 run fill -60 209 17 -60 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -50 207 0 -50 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -53 207 0 -49 208 0 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -57 209 0 -53 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 0 -57 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -48 210 0 -43 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -49 207 19 -49 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -48 210 19 -43 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -46 210 19 -41 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 209 19 -50 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 201 4 -21 210 4 minecraft:jungle_log
execute if score #zs room matches 3 run fill -21 210 12 -21 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 204 12 -21 205 14 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -21 209 8 -21 210 10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -38 201 0 -36 204 0 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -28 203 0 -27 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 210 0 -30 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 209 0 -29 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -36 209 0 -32 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 201 19 -35 210 19 minecraft:jungle_log
execute if score #zs room matches 4 run fill -31 209 19 -31 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 201 19 -33 204 19 minecraft:stone
execute if score #zs room matches 4 run fill -29 208 19 -25 208 19 minecraft:stone
execute if score #zs room matches 4 run fill -38 209 19 -37 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -31 209 19 -26 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -52 201 3 -48 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 4 -53 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 5 -54 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 5 -52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 5 -46 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 6 -30 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 7 -56 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 7 -35 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 7 -29 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 8 -52 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 8 -30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -33 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 11 -46 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 12 -47 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 13 -48 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 14 -49 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 16 -53 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 5 -49 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 5 -49 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 6 -52 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 6 -52 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 6 -48 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 6 -48 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 7 -47 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 7 -47 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 8 -46 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 8 -46 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 1 -52 206 1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -52 207 1 -52 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 206 9 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -34 207 8 -33 207 9 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 14 -26 206 15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -27 207 14 -26 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -50 206 1 minecraft:stone
execute if score #zs room matches 4 run fill -51 207 1 -50 207 1 minecraft:podzol
execute if score #zs room matches 4 positioned -24 201 9 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned -37 201 4 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -43 201 3 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -39 201 18 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned -54 202 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned -50 203 7 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -31 201 15 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned -48 202 4 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -28 201 8 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 4 positioned -30 202 7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -56 201 12 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -41 201 5 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -56 201 11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -38 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -51 203 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -34 202 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -31 201 15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -33 201 14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -34 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -27 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -49 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -26 201 7 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -32 202 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -36 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -46 203 10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -31 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -44 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -39 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -34 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -30 201 2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -44 201 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -58 202 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 run setblock -52 208 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -51 208 1 minecraft:fern keep
execute if score #zs room matches 4 run setblock -50 208 1 minecraft:fern keep
execute if score #zs room matches 4 run setblock -34 208 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -33 208 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -26 208 14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -44 201 16 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned -36 201 16 run function rlk:room/prop/sf_tree
return 5
