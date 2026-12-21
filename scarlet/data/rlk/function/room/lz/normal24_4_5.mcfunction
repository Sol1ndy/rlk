# 구역 건설 (normal24_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -34 -7 200 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 200 -33 -10 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 201 -26 -20 210 -26 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 209 -31 -20 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -30 -20 210 -30 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 210 -27 -1 210 -27 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -25 -1 210 -23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -31 -1 210 -31 minecraft:jungle_log
execute if score #zs room matches 2 run fill -17 201 -40 -17 210 -40 minecraft:jungle_log
execute if score #zs room matches 2 run fill -6 209 -40 -1 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 210 -40 -4 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -40 -1 205 -40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -3 210 -21 -2 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 202 -21 -13 202 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 210 -21 -6 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 201 -21 -8 210 -21 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -39 -7 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -35 -6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -34 -5 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -33 -2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -39 -5 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -39 -5 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -38 -6 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -38 -6 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -35 -5 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -35 -5 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -34 -2 201 -34 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -34 -2 202 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 202 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -39 -2 203 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -38 -5 202 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 -38 -5 203 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -36 -10 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -11 208 -36 -10 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -23 -2 207 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -7 208 -23 -2 208 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -22 -2 207 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 208 -22 -2 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -37 -10 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill -11 208 -37 -10 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -22 -7 207 -22 minecraft:stone
execute if score #zs room matches 2 run fill -7 208 -22 -7 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -10 201 -25 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -4 204 -37 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -12 201 -22 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -17 201 -24 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -16 201 -37 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -18 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -7 201 -30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -19 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -3 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -19 201 -38 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -12 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -5 202 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -4 201 -32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -12 201 -32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -14 201 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 run setblock -11 209 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 209 -22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 209 -23 minecraft:fern keep
execute if score #zs room matches 2 run setblock -5 209 -23 minecraft:fern keep
execute if score #zs room matches 2 run setblock -4 209 -23 minecraft:fern keep
execute if score #zs room matches 2 run setblock -3 209 -22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -22 minecraft:fern keep
execute if score #zs room matches 3 positioned -5 201 -28 run function rlk:room/prop/sf_tree
execute if score #zs room matches 3 positioned -4 201 -30 run function rlk:room/prop/sf_mush_red
return 3
