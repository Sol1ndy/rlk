# 구역 건설 (normal16_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 17 -11 200 18 minecraft:packed_mud
execute if score #zs room matches 2 run fill -7 200 7 -4 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -10 200 8 -8 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 207 9 -20 210 13 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 16 -20 210 16 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 206 7 -20 206 11 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -20 210 11 -20 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 5 -20 210 5 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 205 4 -20 206 4 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 6 -1 210 9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 0 -1 210 5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 9 -1 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 6 -1 209 11 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 1 -1 210 6 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 1 -1 210 1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 201 0 -7 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill -19 210 0 -17 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 209 0 -10 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 208 19 -6 208 19 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -4 209 19 -2 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 201 19 -10 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill -13 209 19 -9 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 19 -20 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 201 19 -16 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -10 201 1 -3 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 2 -11 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 1 -15 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 1 -15 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 2 -17 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 2 -17 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -17 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 1 -17 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 1 -13 207 1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 208 1 -13 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 1 -11 207 1 minecraft:stone
execute if score #zs room matches 2 run fill -12 208 1 -11 208 1 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 16 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -7 202 1 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -10 202 4 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -14 201 15 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -3 201 15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -13 201 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -19 201 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -10 201 6 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -4 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -17 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -3 201 6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -9 202 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -18 201 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -8 202 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 run setblock -14 209 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 209 1 minecraft:fern keep
execute if score #zs room matches 2 run setblock -12 209 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -11 209 1 minecraft:jungle_leaves[persistent=true] keep
return 3
