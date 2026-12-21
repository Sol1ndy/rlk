# 구역 건설 (root5_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -14 200 -15 -13 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -10 200 0 -9 200 1 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -13 200 -9 -12 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -20 207 -18 -20 208 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 210 -14 -20 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -11 -20 210 -11 minecraft:jungle_log
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -10 -20 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -17 -20 209 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 210 -12 -1 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -15 -1 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 -10 -1 210 -8 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -18 -1 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 210 -20 -2 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -13 202 -20 -11 202 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 202 -20 -1 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -4 210 -20 -4 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 1 -20 210 1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -20 207 0 -20 208 1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 209 6 -20 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 10 -20 210 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 3 -1 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 10 -1 207 13 minecraft:stone
execute if score #zs room matches 4 run fill -1 209 0 -1 210 1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 203 19 -2 205 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -7 208 19 -3 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 210 19 -5 210 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -7 209 19 -2 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 207 19 -13 207 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -14 206 19 -14 208 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -12 -16 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -19 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -11 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -12 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -2 -16 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -2 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -1 -17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 0 -18 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 1 -19 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -7 -18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -17 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -5 -16 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -4 -18 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -4 -18 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 0 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 0 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -17 -9 206 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 5 -17 206 5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 207 5 -17 207 5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 6 -19 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 207 6 -19 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 6 -17 206 8 minecraft:stone
execute if score #zs room matches 4 run fill -18 207 6 -17 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 208 -4 -19 208 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -19 207 0 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 0 -19 208 0 minecraft:podzol
execute if score #zs room matches 4 positioned -11 201 -5 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 4 positioned -4 201 -17 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned -5 201 -8 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned -17 202 -11 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -17 201 13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned -6 201 11 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -4 202 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -13 201 4 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -10 201 0 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -16 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -14 201 -18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -19 202 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -11 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -7 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -4 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -7 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -3 203 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -17 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -16 203 -4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -4 202 -1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -3 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -9 201 -7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -4 201 -19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -2 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -18 203 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -13 201 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -14 202 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 run setblock -19 209 -4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 -3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 -1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 6 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 208 6 minecraft:fern keep
execute if score #zs room matches 4 run setblock -18 208 7 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 208 8 minecraft:fern keep
execute if score #zs room matches 4 run setblock -17 209 -16 minecraft:fern keep
execute if score #zs room matches 4 run setblock -17 208 5 minecraft:fern keep
execute if score #zs room matches 4 run setblock -17 208 6 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 208 8 minecraft:fern keep
execute if score #zs room matches 4 run setblock -10 208 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 208 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 208 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -4 201 -11 run function rlk:room/prop/sf_tree
return 5
