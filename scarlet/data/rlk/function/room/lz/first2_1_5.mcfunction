# 구역 건설 (first2_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -3 200 2 -2 200 3 minecraft:packed_mud
execute if score #zs room matches 2 run fill -12 200 6 -9 200 7 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 207 3 -20 208 3 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 9 -20 210 12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 1 -20 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 1 -20 210 3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 10 -20 210 10 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 210 5 -1 210 5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 12 -1 209 17 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -1 209 11 -1 210 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 0 -9 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 210 0 -14 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 201 0 -4 202 0 minecraft:stone
execute if score #zs room matches 2 run fill -16 210 0 -11 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 209 0 -16 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 19 -13 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill -16 209 19 -16 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 201 19 -10 202 19 minecraft:stone
execute if score #zs room matches 2 run fill -8 202 19 -7 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 12 -3 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 13 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 16 -9 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 17 -15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 17 -2 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 17 -6 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 17 -6 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 18 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 18 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -6 201 1 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -11 201 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -14 201 5 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -15 202 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -13 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -11 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -18 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -7 202 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -7 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -3 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -2 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 202 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -10 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -13 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -7 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -9 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 3 minecraft:jungle_leaves[persistent=true] keep
return 3
