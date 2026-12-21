# 구역 건설 (normal21_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -4 200 -51 -2 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -10 200 -54 -7 200 -52 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 209 -52 -20 210 -52 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -55 -20 202 -53 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 -47 -20 210 -43 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -50 -20 210 -45 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -47 -20 210 -46 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -49 -20 210 -45 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -60 -1 210 -60 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 210 -55 -1 210 -52 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -49 -1 210 -49 minecraft:jungle_log
execute if score #zs room matches 2 run fill -13 201 -60 -11 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 201 -60 -5 210 -60 minecraft:jungle_log
execute if score #zs room matches 2 run fill -13 210 -60 -13 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 203 -41 -10 206 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -8 201 -41 -8 202 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 209 -41 -4 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 -41 -3 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 208 -41 -6 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 -52 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -5 201 -47 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -10 201 -55 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 2 positioned -6 201 -57 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -4 201 -56 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -4 201 -45 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -12 201 -47 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -6 201 -56 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -6 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -7 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -10 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -4 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -7 201 -56 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -16 201 -53 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -17 201 -50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -14 201 -52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -9 201 -43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -13 207 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -10 207 -59 minecraft:jungle_leaves[persistent=true] keep
return 3
