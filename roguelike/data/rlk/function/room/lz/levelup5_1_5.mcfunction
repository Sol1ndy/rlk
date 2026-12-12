# 구역 건설 (levelup5_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -7 200 14 -5 200 15 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -17 200 -18 -16 200 -15 minecraft:packed_mud
execute if score #zs room matches 3 run fill -10 200 -11 -9 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -18 200 6 -15 200 9 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -8 200 -8 -4 200 -7 minecraft:packed_mud
execute if score #zs room matches 3 run fill -20 210 -19 -20 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 202 -13 -20 204 -11 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -20 209 -10 -20 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -6 -1 210 -5 minecraft:stone
execute if score #zs room matches 3 run fill -1 209 -16 -1 210 -13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 205 -16 -1 207 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 210 -7 -1 210 -7 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -4 -1 210 -4 minecraft:jungle_log
execute if score #zs room matches 3 run fill -1 209 -12 -1 210 -7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 205 -20 -13 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -7 210 -20 -4 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 206 -20 -11 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -4 203 -20 -3 206 -20 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 14 -20 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 15 -20 210 15 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 201 5 -20 210 5 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 209 18 -20 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 203 14 -20 205 19 minecraft:stone
execute if score #zs room matches 4 run fill -1 209 13 -1 210 15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 5 -1 210 10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 4 -1 210 4 minecraft:jungle_log
execute if score #zs room matches 4 run fill -1 210 5 -1 210 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 18 -1 210 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -6 202 19 -4 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -3 204 19 -2 205 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -6 209 19 -6 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -3 210 19 -2 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 201 19 -6 210 19 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 -19 -2 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -18 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -15 -8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -14 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -12 -3 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 1 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 9 -2 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 10 -3 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 14 -3 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -18 -2 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -18 -2 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -14 -2 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -14 -2 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 3 -4 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 3 -4 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 8 -2 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 8 -2 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -3 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 9 -3 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 3 -2 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -3 203 3 -2 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 -4 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 203 5 -4 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -3 -19 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 206 -3 -19 206 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 2 -16 205 3 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 206 2 -16 206 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -17 -8 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 208 -17 -8 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 9 -19 207 14 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 208 9 -19 208 14 minecraft:podzol
execute if score #zs room matches 4 positioned -16 201 -12 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned -5 201 -7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -6 201 -11 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -19 201 -7 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned -4 201 -2 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -18 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -3 202 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -3 202 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -3 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -18 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -6 203 -18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -10 201 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -3 202 13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -16 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -15 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -8 201 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -13 201 -1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -9 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -12 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -5 202 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -15 201 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 run setblock -19 207 -3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 207 -2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 9 minecraft:fern keep
execute if score #zs room matches 4 run setblock -19 209 10 minecraft:fern keep
execute if score #zs room matches 4 run setblock -19 209 11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 14 minecraft:fern keep
execute if score #zs room matches 4 run setblock -17 207 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 207 2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 207 3 minecraft:fern keep
execute if score #zs room matches 4 run setblock -9 209 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -8 209 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -10 201 -5 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned -12 201 5 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned -12 201 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned -13 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -10 201 -5 run function rlk:room/prop/sf_flower
return 5
