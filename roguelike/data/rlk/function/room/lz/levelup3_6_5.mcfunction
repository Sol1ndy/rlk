# 구역 건설 (levelup3_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 -13 -46 200 -11 minecraft:packed_mud
execute if score #zs room matches 2 run fill -60 210 -7 -60 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 209 -17 -60 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -6 -60 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -15 -41 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -15 -41 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -18 -41 210 -14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -17 -41 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -55 209 -20 -52 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -48 209 -20 -44 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -55 209 -20 -51 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -49 210 -20 -46 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -47 210 -20 -45 210 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -60 209 -20 -55 210 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -47 209 -1 -46 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 201 -1 -55 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -52 201 -1 -49 202 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 210 -1 -57 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -57 209 -1 -56 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -10 -42 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -17 -42 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -14 -44 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -14 -44 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -11 -56 206 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -57 207 -11 -56 207 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -10 -56 206 -10 minecraft:stone
execute if score #zs room matches 2 run fill -57 207 -10 -56 207 -10 minecraft:podzol
execute if score #zs room matches 2 positioned -49 201 -4 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -45 202 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -43 202 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -43 203 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -45 202 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -56 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -58 201 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -58 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -48 201 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -51 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock -56 208 -11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -56 208 -10 minecraft:fern keep
execute if score #zs room matches 3 positioned -55 201 -5 run function rlk:room/prop/sf_tree
execute if score #zs room matches 3 positioned -45 201 -6 run function rlk:room/prop/sf_tree
return 3
