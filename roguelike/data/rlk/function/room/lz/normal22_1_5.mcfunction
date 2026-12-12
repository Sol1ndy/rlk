# 구역 건설 (normal22_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -18 -14 200 -17 minecraft:packed_mud
execute if score #zs room matches 2 run fill -17 200 -9 -13 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 209 -7 -20 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -8 -20 210 -8 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 210 -5 -20 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -18 -20 209 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 206 -16 -20 206 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 -6 -20 210 -6 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 209 -6 -1 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -14 -1 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -16 -1 210 -16 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 210 -12 -1 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -20 -16 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -18 201 -20 -18 202 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -7 206 -20 -7 207 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -5 209 -1 -1 210 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -17 206 -1 -13 207 -1 minecraft:stone
execute if score #zs room matches 2 run fill -16 209 -1 -15 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -1 -16 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill -9 210 -1 -7 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -12 -3 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -11 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -3 -2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -10 -3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -10 -3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -9 -2 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -9 -2 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -4 -2 207 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -2 208 -4 -2 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -6 -2 207 -5 minecraft:stone
execute if score #zs room matches 2 run fill -2 208 -6 -2 208 -5 minecraft:podzol
execute if score #zs room matches 2 positioned -17 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -8 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -6 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -9 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -14 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -11 201 -2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -10 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -19 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 run setblock -2 209 -6 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -4 minecraft:jungle_leaves[persistent=true] keep
return 3
