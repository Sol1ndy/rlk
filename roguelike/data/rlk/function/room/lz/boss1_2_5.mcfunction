# 구역 건설 (boss1_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -4 200 -29 -2 200 -27 minecraft:packed_mud
execute if score #zs room matches 5 run fill -10 200 -5 -8 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -21 200 -30 -20 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -14 200 -5 -13 200 -2 minecraft:packed_mud
execute if score #zs room matches 5 run fill -15 200 -36 -14 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -31 200 -30 -29 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -12 200 -29 -8 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 200 -39 -29 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -28 200 -20 -25 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 200 -31 -28 200 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 200 -19 -36 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -8 200 -11 -6 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -40 209 -35 -40 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -27 -40 210 -24 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 206 -34 -40 206 -31 minecraft:stone
execute if score #zs room matches 5 run fill -40 210 -35 -40 210 -30 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 203 -40 -31 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -27 205 -40 -24 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 209 -40 -36 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 210 -40 -31 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 201 -40 -37 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -40 207 -7 -40 209 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 209 -14 -40 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -9 -40 210 -9 minecraft:jungle_log
execute if score #zs room matches 5 run fill -40 203 -17 -40 203 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -28 208 -1 -26 209 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -40 202 -1 -35 202 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -29 210 -1 -27 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -34 208 -1 -33 209 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -26 203 -1 -22 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -32 210 -1 -31 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 208 -26 -1 208 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 209 -38 -1 210 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 -38 -1 208 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 210 -35 -1 210 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 203 -40 -13 205 -40 minecraft:stone
execute if score #zs room matches 5 run fill -4 204 -40 -2 207 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -3 209 -40 -1 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 209 -40 -6 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill -1 210 -12 -1 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -10 -1 210 -9 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -1 201 -18 -1 210 -18 minecraft:jungle_log
execute if score #zs room matches 5 run fill -1 210 -7 -1 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -16 -1 210 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -20 207 -1 -17 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -18 210 -1 -14 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 209 -1 -5 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -12 201 -1 -12 210 -1 minecraft:jungle_log
execute if score #zs room matches 5 run fill -19 201 -1 -19 210 -1 minecraft:jungle_log
execute if score #zs room matches 5 run fill -20 210 -1 -17 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 positioned -6 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -10 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -17 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -13 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -35 201 -21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -26 201 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -5 201 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -21 201 -20 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -26 201 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -3 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -33 201 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -29 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -24 201 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -13 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -18 201 -21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -30 201 -30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -9 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -3 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -33 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -14 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -36 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -14 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -25 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -18 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -6 201 -23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -38 201 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -31 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -32 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -18 201 -37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -18 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -33 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -5 201 -25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -28 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -17 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -14 201 -38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -3 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -38 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 -24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -8 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -21 201 -4 run function rlk:room/prop/sf_moss
return 6
