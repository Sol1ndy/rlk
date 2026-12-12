# 구역 건설 (normal25_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 201 19 -22 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -26 200 -17 -22 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -32 200 -13 -28 200 -11 minecraft:packed_mud
execute if score #zs room matches 3 run fill -24 200 -10 -22 200 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -26 200 3 -23 200 5 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 -14 -40 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -15 -40 210 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 208 -4 -40 208 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 210 -10 -21 210 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -19 -21 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -17 -21 210 -17 minecraft:jungle_log
execute if score #zs room matches 3 run fill -27 210 -20 -26 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 209 -20 -36 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 210 -20 -28 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -30 201 -20 -30 210 -20 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 210 13 -40 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 14 -40 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 13 -40 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 13 -40 210 14 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 202 17 -40 202 17 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 210 12 -21 210 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 3 -21 210 3 minecraft:jungle_log
execute if score #zs room matches 3 run fill -21 203 11 -21 205 16 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 202 1 -21 205 2 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 210 9 -21 210 11 minecraft:stone
execute if score #zs room matches 3 run fill -30 205 19 -30 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -34 209 19 -29 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -36 210 19 -33 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -29 201 19 -26 204 19 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -3 -35 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -2 -35 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 5 -38 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 6 -33 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -2 -36 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -2 -36 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -1 -36 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -1 -36 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -1 -37 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -39 208 -1 -37 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 5 -36 207 5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 6 -37 207 6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 6 -36 207 6 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -31 186 7 -27 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -38 186 9 -33 199 17 minecraft:stone
execute if score #zs room matches 5 run fill -30 186 8 -28 186 18 minecraft:dirt
execute if score #zs room matches 5 run fill -30 187 8 -28 188 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 189 8 -28 201 18 minecraft:air
execute if score #zs room matches 6 run fill -37 186 10 -34 186 16 minecraft:dirt
execute if score #zs room matches 6 run fill -37 187 10 -34 188 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 189 10 -34 201 16 minecraft:air
execute if score #zs room matches 6 positioned -33 201 -19 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 6 positioned -30 201 -13 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -33 201 -6 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned -31 201 7 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned -35 201 -11 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned -27 201 -15 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -34 201 8 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned -33 201 14 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned -24 201 -7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -35 202 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -37 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -35 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -28 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -23 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -30 201 2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -39 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -39 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -37 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -33 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -28 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -36 201 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -31 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -38 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -36 201 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 run setblock -39 209 -1 minecraft:fern keep
execute if score #zs room matches 6 run setblock -39 209 0 minecraft:fern keep
execute if score #zs room matches 6 run setblock -39 209 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 4 minecraft:fern keep
execute if score #zs room matches 6 run setblock -38 209 -1 minecraft:fern keep
execute if score #zs room matches 6 run setblock -38 209 1 minecraft:fern keep
execute if score #zs room matches 6 run setblock -38 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 0 minecraft:fern keep
execute if score #zs room matches 6 run setblock -37 209 1 minecraft:fern keep
execute if score #zs room matches 6 run setblock -37 209 2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 3 minecraft:fern keep
execute if score #zs room matches 6 run setblock -37 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -25 201 -1 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -28 201 -6 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned -27 201 -10 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned -29 201 -9 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -31 201 -15 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned -25 201 -17 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -30 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -31 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -33 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -28 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -29 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -35 201 -7 run function rlk:room/prop/sf_moss
return 7
