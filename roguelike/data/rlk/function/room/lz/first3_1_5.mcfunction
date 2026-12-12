# 구역 건설 (first3_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 10 -5 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -8 200 13 -6 200 16 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 210 0 -20 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 15 -20 210 17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 12 -20 210 14 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 4 -20 210 9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 8 -20 210 9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 11 -20 210 13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 11 -1 207 15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 4 -1 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 14 -1 210 16 minecraft:stone
execute if score #zs room matches 2 run fill -4 210 0 -2 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 204 0 -18 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -18 209 0 -17 209 0 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -6 210 0 -4 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 19 -9 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 19 -8 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 205 19 -8 207 19 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -17 201 19 -17 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill -14 207 19 -11 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -17 201 7 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -18 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 18 -2 206 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 207 18 -2 207 18 minecraft:podzol
execute if score #zs room matches 2 positioned -15 202 9 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 2 positioned -8 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -3 201 7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -10 201 10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -15 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -6 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -12 201 3 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -14 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -6 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -12 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -14 201 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -17 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -5 208 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -3 208 18 minecraft:jungle_leaves[persistent=true] keep
return 3
