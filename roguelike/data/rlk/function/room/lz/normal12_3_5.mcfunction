# 구역 건설 (normal12_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -25 200 -31 -22 200 -30 minecraft:moss_block
execute if score #zs room matches 3 run fill -38 200 -9 -37 200 -8 minecraft:packed_mud
execute if score #zs room matches 3 run fill -31 200 -14 -30 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -25 200 -34 -24 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -40 209 -26 -40 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 -30 -40 203 -28 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -24 -40 204 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 209 -35 -40 210 -30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 -35 -40 201 -31 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -40 210 -37 -40 210 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 202 -40 -21 203 -35 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -21 209 -34 -21 210 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -33 -21 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 203 -36 -21 205 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -29 201 -40 -29 210 -40 minecraft:jungle_log
execute if score #zs room matches 3 run fill -28 201 -40 -28 210 -40 minecraft:jungle_log
execute if score #zs room matches 3 run fill -32 209 -40 -28 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 -19 -40 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 203 -8 -40 203 -4 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -40 210 -18 -40 210 -14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 203 -15 -40 205 -11 minecraft:stone
execute if score #zs room matches 3 run fill -21 210 -7 -21 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 -11 -21 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 208 -5 -21 208 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -30 201 -1 -26 201 -1 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -28 207 -1 -24 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -30 201 -1 -30 210 -1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 209 -1 -38 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -36 209 -1 -33 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -26 201 -1 -26 210 -1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -38 201 -27 -34 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -26 -39 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -26 -32 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 -25 -34 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -24 -35 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 -24 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 -23 -22 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -25 -35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -25 -35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -24 -36 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -24 -36 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -21 -37 201 -20 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -21 -37 202 -20 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -19 -37 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -19 -37 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -29 -25 205 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -26 206 -29 -25 206 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -28 -25 205 -28 minecraft:stone
execute if score #zs room matches 3 run fill -26 206 -28 -25 206 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -25 -37 207 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 208 -25 -37 208 -23 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -22 -37 207 -22 minecraft:stone
execute if score #zs room matches 3 run fill -39 208 -22 -37 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -30 186 -40 -21 199 -33 minecraft:stone
execute if score #zs room matches 4 run fill -29 186 -34 -21 199 -32 minecraft:stone
execute if score #zs room matches 4 run fill -29 186 -39 -22 186 -34 minecraft:dirt
execute if score #zs room matches 4 run fill -29 187 -39 -22 188 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 189 -39 -22 201 -34 minecraft:air
execute if score #zs room matches 5 run fill -28 186 -33 -22 186 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -28 187 -33 -22 188 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 189 -33 -22 201 -33 minecraft:air
execute if score #zs room matches 5 positioned -34 201 -14 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned -28 201 -32 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 5 positioned -28 201 -10 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned -24 201 -26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned -30 201 -28 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned -36 201 -36 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 5 positioned -37 201 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned -33 201 -31 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 5 positioned -31 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -39 202 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -23 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -28 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -34 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -32 202 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -22 202 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -26 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -23 202 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -29 201 -32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -38 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -31 201 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -35 202 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -24 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -27 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -38 203 -21 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -37 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -36 203 -20 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -25 201 -12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 run setblock -39 209 -24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 209 -25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 209 -23 minecraft:fern keep
execute if score #zs room matches 5 run setblock -38 209 -22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -23 minecraft:fern keep
execute if score #zs room matches 5 run setblock -37 209 -22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -26 207 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -25 207 -29 minecraft:fern keep
execute if score #zs room matches 5 run setblock -25 207 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -33 201 -7 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned -30 201 -11 run function rlk:room/prop/sf_tree
return 6
