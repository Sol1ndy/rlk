# 구역 건설 (normal11_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 29 -26 200 30 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -38 200 29 -37 200 32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -30 200 33 -27 200 34 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -38 200 25 -34 200 27 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 209 26 -40 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 20 -40 210 21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 24 -40 210 26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 35 -40 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 23 -40 210 23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 20 -40 202 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 31 -21 201 31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 26 -21 202 26 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 27 -21 210 29 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 210 20 -37 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 209 20 -21 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 210 20 -34 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 206 39 -27 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -30 201 39 -28 202 39 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -34 201 39 -34 210 39 minecraft:jungle_log
execute if score #zs room matches 2 run fill -38 201 39 -35 203 39 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -30 210 39 -25 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -29 201 35 -27 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 36 -22 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 38 -30 206 38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -34 207 38 -30 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -39 201 23 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -36 201 32 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -39 201 37 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -36 201 26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -22 201 33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -29 201 34 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -25 202 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -37 201 21 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -37 201 26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -36 201 33 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -22 201 28 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -32 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -37 201 35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -32 201 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -35 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -23 202 37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 run setblock -34 208 38 minecraft:fern keep
execute if score #zs room matches 2 run setblock -33 208 38 minecraft:fern keep
execute if score #zs room matches 2 run setblock -32 208 38 minecraft:jungle_leaves[persistent=true] keep
return 3
