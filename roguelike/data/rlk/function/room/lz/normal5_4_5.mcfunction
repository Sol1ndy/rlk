# 구역 건설 (normal5_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -35 -3 200 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -32 -20 205 -30 minecraft:stone
execute if score #zs room matches 2 run fill -20 203 -35 -20 205 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 -28 -20 210 -28 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 210 -25 -20 210 -23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -36 -20 210 -36 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 209 -36 -20 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -36 -1 210 -32 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -37 -1 208 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 -35 -1 210 -35 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 201 -35 -1 210 -35 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 210 -27 -1 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 204 -40 -9 204 -40 minecraft:stone
execute if score #zs room matches 2 run fill -4 209 -40 -4 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 210 -40 -5 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 -21 -9 203 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -3 204 -21 -3 205 -21 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -11 209 -21 -7 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 210 -21 -3 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -39 -19 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -39 -8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -34 -15 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -31 -19 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -30 -16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -39 -10 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -39 -10 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -36 -18 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -36 -10 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -36 -10 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -35 -15 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -35 -15 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -34 -19 201 -32 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -34 -19 202 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -34 -16 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -34 -16 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -36 -16 207 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 208 -36 -16 208 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -25 -19 207 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 208 -25 -19 208 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -19 207 -22 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -24 -19 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -13 203 -39 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -9 202 -39 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -4 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -16 203 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -11 201 -23 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -13 201 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -7 201 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 203 -31 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -5 201 -24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -12 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -19 209 -24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -17 209 -35 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -4 201 -37 run function rlk:room/prop/sf_tree
execute if score #zs room matches 3 positioned -6 201 -36 run function rlk:room/prop/sf_flower
return 3
