# 구역 건설 (first3_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -26 200 -16 -23 200 -15 minecraft:packed_mud
execute if score #zs room matches 2 run fill -40 201 -18 -40 210 -18 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 210 -17 -40 210 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -2 -40 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -5 -21 210 -4 minecraft:stone
execute if score #zs room matches 2 run fill -21 210 -4 -21 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -9 -21 210 -9 minecraft:jungle_log
execute if score #zs room matches 2 run fill -34 201 -20 -34 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -39 209 -20 -36 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -25 209 -20 -21 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 209 -20 -31 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -32 209 -1 -28 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 205 -1 -28 206 -1 minecraft:stone
execute if score #zs room matches 2 run fill -23 209 -1 -21 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -29 206 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -30 207 -17 -29 207 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -19 -22 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -24 208 -19 -22 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 207 -19 minecraft:stone
execute if score #zs room matches 2 run fill -27 208 -19 -25 208 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -35 201 -4 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -30 201 -4 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -36 201 -15 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -33 201 -5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -28 201 -13 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -27 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -34 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -28 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -39 201 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -33 201 -4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -38 201 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -35 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -25 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -38 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -30 208 -17 minecraft:fern keep
execute if score #zs room matches 2 run setblock -30 208 -16 minecraft:fern keep
execute if score #zs room matches 2 run setblock -29 208 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -29 208 -16 minecraft:fern keep
execute if score #zs room matches 2 run setblock -27 209 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -25 209 -19 minecraft:fern keep
execute if score #zs room matches 2 run setblock -24 209 -19 minecraft:fern keep
execute if score #zs room matches 2 run setblock -22 209 -19 minecraft:fern keep
return 3
