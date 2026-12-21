# 구역 건설 (boss0_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill -27 200 -7 -26 200 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 200 -12 -19 200 -10 minecraft:packed_mud
execute if score #zs room matches 5 run fill -11 200 -8 -8 200 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 200 -38 -17 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -8 200 -28 -6 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -12 200 -11 -9 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -8 200 -38 -5 200 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -36 -40 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -30 -40 210 -30 minecraft:jungle_log
execute if score #zs room matches 5 run fill -40 203 -24 -40 205 -22 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -40 209 -40 -40 210 -39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -34 -40 210 -29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 206 -35 -40 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill -31 201 -40 -31 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -28 201 -40 -28 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -31 209 -40 -26 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 210 -40 -21 210 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -26 201 -40 -26 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -40 205 -12 -40 205 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 209 -4 -40 210 -2 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -40 210 -10 -40 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -14 -40 210 -11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -19 -40 210 -19 minecraft:jungle_log
execute if score #zs room matches 5 run fill -28 206 -1 -26 209 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -28 210 -1 -27 210 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -25 210 -1 -21 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 203 -1 -28 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 209 -37 -1 210 -37 minecraft:stone
execute if score #zs room matches 5 run fill -1 202 -29 -1 203 -25 minecraft:stone
execute if score #zs room matches 5 run fill -1 210 -23 -1 210 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 210 -40 -12 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 201 -40 -7 203 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -8 205 -40 -8 206 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -6 210 -40 -1 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -20 -1 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill -1 210 -9 -1 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -5 -1 210 -5 minecraft:jungle_log
execute if score #zs room matches 5 run fill -1 210 -17 -1 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 210 -1 -10 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 206 -1 -19 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -11 209 -1 -10 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -20 209 -1 -15 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 210 -1 -9 210 -1 minecraft:jungle_leaves[persistent=true]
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
execute if score #zs room matches 5 positioned -11 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -9 201 -27 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -15 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -16 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -7 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -13 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -25 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -4 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -12 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -14 201 -24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -30 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -28 201 -35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -23 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -34 201 -32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -22 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -22 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -25 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -29 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -28 201 -16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -26 201 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -18 201 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -22 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -12 201 -2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -4 201 -2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -10 201 -31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -10 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -22 201 -36 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -5 201 -38 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -36 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -10 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -23 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -16 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -15 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -19 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -38 201 -22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -23 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -23 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -24 201 -25 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -29 201 -35 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -9 201 -3 run function rlk:room/prop/sf_fern
return 6
