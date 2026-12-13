# 구역 건설 (normal4_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 16 -28 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -28 200 16 -26 200 17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -32 200 11 -28 200 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 14 -40 203 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 202 1 -40 205 6 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 12 -40 210 12 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 210 2 -40 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 12 -21 210 12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 14 -21 210 14 minecraft:jungle_log
execute if score #zs room matches 2 run fill -21 201 12 -21 210 12 minecraft:jungle_log
execute if score #zs room matches 2 run fill -21 210 16 -21 210 16 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 5 -21 210 10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 10 -21 210 15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 206 0 -29 208 0 minecraft:stone
execute if score #zs room matches 2 run fill -35 209 0 -32 209 0 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -30 201 0 -25 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 207 0 -28 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 19 -36 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 19 -36 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 19 -38 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 209 19 -35 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 209 19 -35 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 201 19 -30 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -27 201 1 -27 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 2 positioned -31 201 4 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 2 positioned -35 201 1 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 2 positioned -36 201 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -22 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -28 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -27 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -24 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -37 201 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -29 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -23 203 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -38 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -36 201 15 run function rlk:room/prop/p_litter
return 3
