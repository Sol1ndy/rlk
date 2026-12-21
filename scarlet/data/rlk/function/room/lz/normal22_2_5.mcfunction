# 구역 건설 (normal22_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -36 200 -5 -34 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -28 200 -10 -26 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 209 -8 -40 210 -4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -5 -40 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -19 -40 210 -18 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 -16 -40 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -8 -40 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -16 -40 202 -16 minecraft:stone
execute if score #zs room matches 2 run fill -21 204 -8 -21 206 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 -6 -21 210 -2 minecraft:stone
execute if score #zs room matches 2 run fill -21 209 -18 -21 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 -7 -21 209 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 206 -2 -21 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 208 -20 -21 210 -18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -34 202 -20 -29 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -34 210 -20 -29 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 209 -20 -37 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 206 -20 -32 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill -26 209 -1 -21 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 208 -1 -28 210 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -32 209 -1 -27 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 210 -1 -23 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -35 201 -17 -35 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -16 -36 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -16 -32 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -15 -37 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -15 -31 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -10 -38 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -9 -37 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -8 -36 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -36 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -14 -36 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -13 -38 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -9 -36 202 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -22 201 -19 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -37 201 -4 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -26 201 -17 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -37 201 -19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -35 202 -12 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 2 positioned -39 202 -15 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -22 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -39 201 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -25 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -24 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -39 202 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -37 203 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -32 201 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -30 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -35 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -24 201 -4 run function rlk:room/prop/sf_fern
return 3
