# 구역 건설 (normal17_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 11 -14 200 12 minecraft:packed_mud
execute if score #zs room matches 2 run fill -11 200 6 -10 200 7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 209 15 -20 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 9 -20 206 9 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -20 202 7 -20 205 8 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -1 201 0 -1 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 203 3 -1 206 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 209 7 -1 210 12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 13 -1 210 13 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 209 4 -1 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 3 -1 210 3 minecraft:jungle_log
execute if score #zs room matches 2 run fill -2 210 0 -2 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -18 210 0 -17 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 210 0 -11 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 209 19 -1 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 210 19 -11 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 19 -20 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill -13 203 19 -10 206 19 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -4 208 19 -3 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -17 210 19 -17 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -19 201 1 -19 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 1 -10 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 5 -11 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 6 -15 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -2 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 17 -5 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 1 -12 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 1 -12 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -12 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -12 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 5 -15 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 5 -15 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -2 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 17 -2 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 18 -4 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 18 -4 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 18 -2 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 18 -2 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 3 -16 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -16 208 3 -16 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 4 -15 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -15 208 4 -15 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 3 -15 207 3 minecraft:stone
execute if score #zs room matches 2 run fill -15 208 3 -15 208 3 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 3 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -7 201 15 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -17 201 9 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -6 201 14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -3 201 10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -2 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -2 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -13 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -12 203 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -14 201 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -13 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -15 202 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -15 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -15 209 4 minecraft:fern keep
return 3
