# 구역 건설 (levelup11_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 40 -21 209 40 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 59 -21 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 41 -21 208 58 minecraft:air
execute if score #zs room matches 1 run fill -39 209 41 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 40 -2 209 40 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 59 -2 209 59 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 3 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -13 200 54 -10 200 57 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 200 47 -17 200 49 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -16 200 54 -13 200 56 minecraft:packed_mud
execute if score #zs room matches 3 run fill -4 200 48 -2 200 49 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -37 200 55 -36 200 58 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -40 209 50 -40 210 52 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 52 -40 210 52 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 209 59 -40 210 59 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -40 201 49 -40 210 49 minecraft:jungle_log
execute if score #zs room matches 3 run fill -40 201 47 -40 210 47 minecraft:jungle_log
execute if score #zs room matches 3 run fill -35 201 40 -35 210 40 minecraft:jungle_log
execute if score #zs room matches 3 run fill -26 201 40 -26 210 40 minecraft:jungle_log
execute if score #zs room matches 3 run fill -39 210 40 -36 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -37 210 40 -32 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -26 210 59 -25 210 59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -29 209 59 -29 210 59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 205 59 -32 207 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -28 210 59 -25 210 59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 42 -1 210 42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 203 46 -1 204 51 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 210 51 -1 210 53 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 208 48 -1 209 53 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -16 201 40 -16 210 40 minecraft:jungle_log
execute if score #zs room matches 3 run fill -12 204 40 -7 206 40 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -10 207 40 -5 208 40 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -15 210 59 -13 210 59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -7 208 59 -5 209 59 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -8 210 59 -6 210 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 210 59 -15 210 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 40 -21 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 41 -21 210 58 minecraft:air
execute if score #zs room matches 3 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 3 run fill -18 201 41 -18 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 42 -6 201 43 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 44 -17 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 44 -7 201 47 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 45 -16 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 45 -8 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 46 -15 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 47 -14 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 47 -9 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 48 -11 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 49 -10 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 50 -25 201 50 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 51 -28 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 51 -25 201 54 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 52 -29 201 52 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 53 -31 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 55 -23 201 55 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 56 -23 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 57 -30 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 57 -24 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill -29 201 58 -28 201 58 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 41 -9 201 46 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 41 -9 202 46 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 42 -8 201 44 minecraft:dirt
execute if score #zs room matches 3 run fill -8 202 42 -8 202 44 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 44 -12 201 44 minecraft:dirt
execute if score #zs room matches 3 run fill -16 202 44 -12 202 44 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 45 -12 201 45 minecraft:dirt
execute if score #zs room matches 3 run fill -15 202 45 -12 202 45 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 46 -12 201 46 minecraft:dirt
execute if score #zs room matches 3 run fill -14 202 46 -12 202 46 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 47 -11 201 47 minecraft:dirt
execute if score #zs room matches 3 run fill -13 202 47 -11 202 47 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 51 -26 201 51 minecraft:dirt
execute if score #zs room matches 3 run fill -27 202 51 -26 202 51 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 52 -28 201 52 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 52 -28 202 52 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 52 -26 201 54 minecraft:dirt
execute if score #zs room matches 4 run fill -26 202 52 -26 202 54 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 53 -30 201 53 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 53 -30 202 53 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 55 -30 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 55 -30 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 55 -25 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -25 202 55 -25 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 56 -29 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -29 202 56 -29 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 56 -24 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 56 -24 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 57 -26 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 57 -26 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 52 -27 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -27 203 52 -27 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 53 -28 202 53 minecraft:dirt
execute if score #zs room matches 4 run fill -28 203 53 -28 203 53 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 55 -28 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -28 203 55 -28 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 55 -26 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -26 203 55 -26 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 51 -11 206 52 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -12 207 51 -11 207 52 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 41 -16 207 43 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 208 41 -16 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 41 -12 207 43 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -12 208 41 -12 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 53 -29 207 55 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -29 208 53 -29 208 55 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 54 -30 207 54 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 208 54 -30 208 54 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 54 -28 207 54 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -28 208 54 -28 208 54 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 41 -13 207 43 minecraft:stone
execute if score #zs room matches 4 run fill -15 208 41 -13 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 58 -25 207 58 minecraft:stone
execute if score #zs room matches 4 run fill -27 208 58 -25 208 58 minecraft:podzol
execute if score #zs room matches 4 run fill -40 186 46 -30 199 50 minecraft:stone
execute if score #zs room matches 5 run fill -40 186 51 -34 199 59 minecraft:stone
execute if score #zs room matches 5 run fill -39 186 47 -31 186 49 minecraft:dirt
execute if score #zs room matches 5 run fill -39 187 47 -31 188 49 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 189 47 -31 201 49 minecraft:air
execute if score #zs room matches 6 run fill -39 186 52 -35 186 58 minecraft:dirt
execute if score #zs room matches 6 run fill -39 187 52 -35 188 58 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -39 189 52 -35 201 58 minecraft:air
execute if score #zs room matches 6 positioned -30 201 48 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned -7 202 41 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned -27 201 47 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 6 positioned -20 201 43 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -7 201 49 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -33 201 50 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned -20 201 56 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -25 202 50 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned -16 201 55 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -18 201 54 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -25 201 49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -5 201 57 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -2 201 49 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -14 201 52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -3 201 48 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -26 203 51 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -21 201 44 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -7 202 44 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -28 201 42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -37 201 42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -17 201 55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -15 201 50 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -29 201 50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -16 201 54 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -28 203 52 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -20 201 45 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -18 201 50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -31 201 47 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -22 201 53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -11 203 45 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -7 202 43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -39 201 46 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 run setblock -30 209 54 minecraft:fern keep
execute if score #zs room matches 6 run setblock -29 209 55 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -26 209 58 minecraft:fern keep
execute if score #zs room matches 6 run setblock -25 209 58 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -17 209 41 minecraft:fern keep
execute if score #zs room matches 6 run setblock -17 209 42 minecraft:fern keep
execute if score #zs room matches 6 run setblock -16 209 42 minecraft:fern keep
execute if score #zs room matches 6 run setblock -15 209 41 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -15 209 42 minecraft:fern keep
execute if score #zs room matches 6 run setblock -15 209 43 minecraft:fern keep
execute if score #zs room matches 6 run setblock -14 209 41 minecraft:fern keep
execute if score #zs room matches 6 run setblock -14 209 42 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 42 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -12 209 41 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -12 209 42 minecraft:fern keep
execute if score #zs room matches 6 run setblock -12 208 51 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 208 51 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 208 52 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -11 201 55 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -7 201 55 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 7 positioned -7 201 52 run function rlk:room/prop/sf_mush_brown
return 7
