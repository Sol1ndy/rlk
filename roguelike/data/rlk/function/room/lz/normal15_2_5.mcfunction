# 구역 건설 (normal15_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -40 -22 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -38 200 -21 -37 200 -19 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 200 -17 -38 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 200 -35 -35 200 -32 minecraft:packed_mud
execute if score #zs room matches 4 run fill -53 200 -5 -49 200 -4 minecraft:packed_mud
execute if score #zs room matches 4 run fill -32 200 -16 -30 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -39 200 -23 -38 200 -20 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 209 -13 -60 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -20 -60 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 -9 -60 209 -9 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -60 210 -18 -60 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 209 -20 -51 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -47 210 -20 -46 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -42 209 -20 -41 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 201 -20 -41 203 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -42 202 -20 -41 205 -20 minecraft:stone
execute if score #zs room matches 4 run fill -50 210 -20 -46 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 209 -1 -50 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 201 -1 -49 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 208 -1 -57 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -39 -40 202 -34 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -40 201 -35 -40 210 -35 minecraft:jungle_log
execute if score #zs room matches 4 run fill -40 209 -30 -40 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -35 -21 210 -35 minecraft:jungle_log
execute if score #zs room matches 4 run fill -21 210 -29 -21 210 -29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -27 -21 210 -24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -32 -21 210 -30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -22 -21 201 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -21 209 -31 -21 210 -30 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 209 -40 -27 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -35 209 -40 -35 210 -40 minecraft:stone
execute if score #zs room matches 4 run fill -22 210 -40 -22 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 209 -40 -24 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 210 -40 -25 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -10 -21 210 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 202 -19 -21 203 -17 minecraft:stone
execute if score #zs room matches 4 run fill -21 207 -10 -21 207 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -32 209 -1 -29 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 209 -1 -32 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 210 -1 -36 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill -28 210 -1 -26 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -30 -22 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -29 -28 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -29 -22 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -28 -29 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -26 -27 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -23 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -25 -24 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -24 -25 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -19 -55 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -18 -54 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -17 -54 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -12 -56 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -12 -35 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -11 -57 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -11 -55 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -10 -49 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -10 -35 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -9 -38 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -8 -38 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -6 -37 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -5 -36 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -5 -32 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -4 -34 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -29 -23 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -29 -23 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -26 -24 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -26 -24 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -25 -28 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -25 -28 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -18 -57 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -18 -57 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -17 -56 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -17 -56 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -11 -50 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -11 -50 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -10 -36 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -10 -36 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -9 -37 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -9 -37 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -28 202 -23 -28 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -11 -51 201 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -51 202 -11 -51 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -11 -49 201 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -49 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -24 -29 202 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 -24 -29 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -25 -29 202 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -29 203 -25 -29 203 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -29 202 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -29 203 -23 -29 203 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -16 -52 202 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -52 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -16 -48 202 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -48 203 -16 -48 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -12 -49 202 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -51 203 -12 -49 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -16 -49 202 -13 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -12 -52 202 -12 minecraft:stone
execute if score #zs room matches 5 run fill -52 203 -12 -52 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -12 -48 202 -12 minecraft:stone
execute if score #zs room matches 5 run fill -48 203 -12 -48 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -26 -30 203 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -36 204 -26 -30 204 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -24 -34 203 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -36 204 -24 -34 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -24 -30 203 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -30 204 -24 -30 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -24 -31 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill -33 204 -24 -31 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -22 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -23 208 -24 -22 208 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -18 -30 207 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -31 208 -18 -30 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -29 186 -40 -21 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill -46 186 -7 -40 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill -28 186 -39 -22 186 -33 minecraft:dirt
execute if score #zs room matches 7 run fill -28 187 -39 -22 188 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 7 run fill -28 189 -39 -22 201 -33 minecraft:air
execute if score #zs room matches 8 run fill -45 186 -6 -41 186 -2 minecraft:dirt
execute if score #zs room matches 8 run fill -45 187 -6 -41 188 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -45 189 -6 -41 201 -2 minecraft:air
execute if score #zs room matches 8 positioned -30 201 -36 run function rlk:room/prop/sf_rock
execute if score #zs room matches 8 positioned -27 201 -20 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -48 201 -6 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 8 positioned -36 201 -30 run function rlk:room/prop/sf_rock
execute if score #zs room matches 8 positioned -55 201 -7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 8 positioned -27 203 -28 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -52 201 -9 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 8 positioned -32 201 -32 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 8 positioned -54 201 -19 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 8 positioned -47 201 -17 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 8 positioned -40 201 -3 run function rlk:room/prop/sf_rock
execute if score #zs room matches 8 positioned -25 201 -4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 8 positioned -24 201 -18 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 8 positioned -44 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -39 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -42 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -27 201 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -48 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -24 203 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -36 201 -33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -24 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -45 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -44 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -30 201 -35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -54 202 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -30 201 -34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -33 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -49 204 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -26 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -46 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -22 202 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -39 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -24 203 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -50 201 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -31 201 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -27 202 -26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -35 205 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -22 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -34 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -50 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -26 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -37 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -35 202 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -38 202 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 run setblock -31 209 -18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -23 209 -24 minecraft:fern keep
execute if score #zs room matches 8 run setblock -23 209 -23 minecraft:fern keep
execute if score #zs room matches 8 run setblock -23 209 -21 minecraft:fern keep
execute if score #zs room matches 8 run setblock -22 209 -24 minecraft:fern keep
execute if score #zs room matches 8 run setblock -22 209 -23 minecraft:fern keep
execute if score #zs room matches 8 run setblock -22 209 -22 minecraft:fern keep
execute if score #zs room matches 8 run setblock -22 209 -21 minecraft:fern keep
execute if score #zs room matches 8 run setblock -22 209 -20 minecraft:fern keep
execute if score #zs room matches 9 positioned -35 201 -18 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -44 201 -16 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -40 201 -13 run function rlk:room/prop/sf_tree
return 9
