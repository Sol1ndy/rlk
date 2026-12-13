# 구역 건설 (first2_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -53 200 -3 -49 200 -2 minecraft:packed_mud
execute if score #zs room matches 2 run fill -47 200 -13 -46 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -60 209 -18 -60 210 -18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 201 -1 -60 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill -60 204 -7 -60 207 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -41 201 -12 -41 210 -12 minecraft:jungle_log
execute if score #zs room matches 2 run fill -41 201 -11 -41 210 -11 minecraft:jungle_log
execute if score #zs room matches 2 run fill -41 210 -4 -41 210 -4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 204 -19 -41 207 -17 minecraft:stone
execute if score #zs room matches 2 run fill -41 209 -11 -41 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -6 -41 210 -3 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -55 201 -20 -55 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -58 203 -20 -57 206 -20 minecraft:stone
execute if score #zs room matches 2 run fill -45 201 -20 -45 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -50 208 -1 -46 208 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -55 210 -1 -54 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -43 206 -1 -43 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -60 205 -1 -60 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -56 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -18 -55 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -17 -56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -17 -54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -53 201 -15 -53 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -14 -56 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -13 -58 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -10 -59 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -7 -42 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -5 -44 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -17 -57 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -17 -57 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -16 -56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -16 -56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -14 -58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -13 -59 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -13 -59 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -5 -42 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -5 -42 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 206 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -44 207 -19 -42 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -18 -42 206 -18 minecraft:stone
execute if score #zs room matches 2 run fill -44 207 -18 -42 207 -18 minecraft:podzol
execute if score #zs room matches 2 positioned -47 201 -17 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -59 202 -9 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -46 201 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -50 201 -15 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -51 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -59 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -49 201 -3 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -54 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -55 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -59 202 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -54 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -45 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -54 202 -15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -46 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -55 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -44 208 -18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -43 208 -19 minecraft:fern keep
execute if score #zs room matches 2 run setblock -43 208 -18 minecraft:fern keep
execute if score #zs room matches 2 run setblock -42 208 -19 minecraft:fern keep
execute if score #zs room matches 2 run setblock -42 208 -18 minecraft:jungle_leaves[persistent=true] keep
return 3
