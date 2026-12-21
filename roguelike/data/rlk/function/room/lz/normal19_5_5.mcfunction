# 구역 건설 (normal19_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -16 200 7 -14 200 10 minecraft:packed_mud
execute if score #zs room matches 3 run fill -14 200 1 -13 200 2 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 200 11 -17 200 12 minecraft:packed_mud
execute if score #zs room matches 3 run fill -5 200 15 -2 200 16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -7 200 11 -6 200 12 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -34 200 12 -33 200 15 minecraft:packed_mud
execute if score #zs room matches 3 run fill -40 210 1 -40 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 9 -40 210 9 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 201 13 -40 210 13 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 210 8 -40 210 11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 203 0 -36 205 0 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -34 210 0 -32 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 203 0 -23 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -28 201 19 -24 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -36 209 19 -33 210 19 minecraft:stone
execute if score #zs room matches 3 run fill -27 209 19 -27 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 209 19 -32 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -36 206 19 -35 206 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 209 11 -1 210 12 minecraft:stone
execute if score #zs room matches 3 run fill -1 210 9 -1 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 202 2 -1 204 4 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 206 9 -1 209 14 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 209 0 -19 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -7 209 0 -4 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -11 210 0 -8 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 209 19 -2 210 19 minecraft:stone
execute if score #zs room matches 3 run fill -12 210 19 -12 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -4 210 19 -1 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -27 201 1 -26 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 2 -25 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 2 -2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 3 -26 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 4 -24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 4 -18 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 5 -19 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 6 -5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 8 -2 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 14 -15 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 15 -16 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 16 -22 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 1 -18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -25 202 1 -18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 2 -18 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 2 -18 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 4 -19 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 4 -19 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 16 -15 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 16 -15 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 7 -31 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -32 207 7 -31 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -12 186 9 -4 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -30 186 11 -25 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -11 186 10 -5 186 14 minecraft:dirt
execute if score #zs room matches 5 run fill -11 187 10 -5 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 189 10 -5 201 14 minecraft:air
execute if score #zs room matches 6 run fill -29 186 12 -26 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -29 187 12 -26 188 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -29 189 12 -26 201 18 minecraft:air
execute if score #zs room matches 6 positioned -12 201 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -2 202 5 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -23 203 3 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned -36 201 9 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned -26 201 9 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned -29 201 6 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 6 positioned -36 201 5 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned -32 201 14 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 6 positioned -20 203 18 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 6 positioned -30 201 4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned -25 201 12 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -39 201 14 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned -39 201 3 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned -14 201 10 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -20 203 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -28 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -29 201 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -38 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -14 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -37 201 15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -23 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -36 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -32 201 4 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -10 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -30 201 12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -22 203 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -31 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -33 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -29 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -20 201 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -8 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -8 201 14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -31 201 6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -29 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -13 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 run setblock -32 208 7 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -31 208 8 minecraft:fern keep
execute if score #zs room matches 7 positioned -15 201 7 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -13 201 8 run function rlk:room/prop/sf_fern
return 7
