# 구역 건설 (levelup0_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 10 200 -5 13 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -12 200 -14 -9 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 7 200 -4 10 200 -2 minecraft:packed_mud
execute if score #zs room matches 3 run fill 6 200 -10 7 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 10 200 -9 11 200 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill 11 200 -5 12 200 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -17 -20 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 -9 -20 207 -8 minecraft:stone
execute if score #zs room matches 3 run fill -20 202 -8 -20 202 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 209 -17 -20 210 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -9 209 -20 -5 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 201 -20 -18 210 -20 minecraft:jungle_log
execute if score #zs room matches 3 run fill -6 205 -20 -2 207 -20 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -19 209 -1 -17 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 201 -1 -6 210 -1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -13 209 -1 -13 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -9 201 -1 -9 210 -1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -15 207 -1 -14 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 208 -13 19 210 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 209 -6 19 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -14 19 210 -12 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 10 206 -20 15 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 10 210 -20 10 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 210 -20 9 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 208 -20 19 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 8 208 -20 12 210 -20 minecraft:stone
execute if score #zs room matches 4 run fill 7 208 -20 9 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 14 207 -1 16 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 -1 0 210 -1 minecraft:jungle_log
execute if score #zs room matches 4 run fill 5 209 -1 7 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 5 210 -1 6 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 210 -1 3 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 205 -1 8 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -15 201 -19 -14 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -19 -5 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -19 13 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 7 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -18 12 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -17 -15 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -17 -4 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -16 11 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 10 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -13 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -11 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -4 -11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -3 4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -2 -9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -19 -7 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -19 -7 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 12 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 12 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 11 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -18 11 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -17 -7 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -17 -7 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -16 10 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -16 10 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -4 -10 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -4 -10 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -3 3 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -3 3 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -6 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -2 -6 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -2 2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -2 2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -5 -6 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 -5 -6 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -4 -7 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -4 -7 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -4 -5 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -5 203 -4 -5 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -3 2 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 -3 2 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 1 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -1 203 -2 1 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 206 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 207 -4 -19 207 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -19 206 -5 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 -6 -19 207 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -17 -13 207 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -14 208 -17 -13 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -16 -13 207 -16 minecraft:stone
execute if score #zs room matches 4 run fill -14 208 -16 -13 208 -16 minecraft:podzol
execute if score #zs room matches 4 positioned 3 201 -15 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -9 202 -6 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned -6 202 -19 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 4 positioned -15 201 -8 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned -17 201 -11 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 16 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 0 201 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 3 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 9 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -4 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -1 201 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 14 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -4 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 16 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -6 202 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -7 201 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 7 201 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -6 202 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 18 201 -15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 8 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -17 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -9 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -1 201 -15 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -11 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -11 203 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 14 201 -5 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 run setblock -19 208 -6 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 -4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -14 209 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -13 209 -17 minecraft:fern keep
execute if score #zs room matches 4 run setblock -13 209 -16 minecraft:jungle_leaves[persistent=true] keep
return 5
