# 구역 건설 (levelup8_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 -8 -38 200 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -4 -40 205 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 -12 -40 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -1 -40 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 209 -4 -40 210 -4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 203 -13 -21 205 -11 minecraft:stone
execute if score #zs room matches 2 run fill -21 203 -14 -21 204 -14 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -10 -21 201 -7 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -35 201 -20 -35 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -29 205 -20 -29 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill -36 209 -20 -34 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 201 -20 -29 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -28 209 -20 -27 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 209 -20 -23 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 209 -1 -34 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 210 -1 -24 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 209 -1 -27 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -28 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -18 -39 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -15 -29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -37 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -13 -36 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -19 -36 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -19 -36 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -19 -29 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -19 -29 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -18 -37 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -18 -37 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -18 -29 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 -18 -29 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -16 -30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -16 -30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -19 -31 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -35 203 -19 -31 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -18 -36 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -36 203 -18 -36 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -18 -30 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -30 203 -18 -30 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -17 -31 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 203 -17 -31 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -17 -34 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -35 208 -17 -34 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -25 201 -7 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -24 201 -4 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -36 201 -8 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -25 201 -16 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -25 201 -11 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 2 positioned -23 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -31 201 -10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -33 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -22 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -39 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -27 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -27 202 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -37 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -23 201 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -24 201 -7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 run setblock -35 209 -17 minecraft:fern keep
execute if score #zs room matches 2 run setblock -35 209 -16 minecraft:fern keep
execute if score #zs room matches 2 run setblock -34 209 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -34 209 -16 minecraft:jungle_leaves[persistent=true] keep
return 3
