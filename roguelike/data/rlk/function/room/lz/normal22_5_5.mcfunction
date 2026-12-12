# 구역 건설 (normal22_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 12 -14 200 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 200 12 -14 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -12 200 9 -11 200 11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 15 -20 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 5 -20 205 7 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 11 -20 210 11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 6 -20 203 9 minecraft:stone
execute if score #zs room matches 2 run fill -20 206 7 -20 207 9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 2 -1 210 6 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 14 -1 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 208 14 -1 209 17 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 7 -1 210 8 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -1 210 7 -1 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 204 0 -9 206 0 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -10 210 0 -5 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 202 0 -6 202 0 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -8 201 0 -3 203 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -10 209 0 -10 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 0 -15 204 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 19 -18 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 209 19 -3 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 209 19 -17 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 202 19 -11 202 19 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -6 201 19 -6 204 19 minecraft:stone
execute if score #zs room matches 2 run fill -8 210 19 -6 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 5 -2 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 6 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 14 -2 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 7 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 7 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -4 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -4 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 15 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 15 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 17 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -5 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 16 -5 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 17 -6 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -10 203 17 -6 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -4 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 17 -4 203 18 minecraft:podzol
execute if score #zs room matches 2 positioned -10 204 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -17 201 3 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -17 201 10 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -16 201 18 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -15 201 13 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -4 203 8 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -3 201 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -12 203 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -12 201 6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -9 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -5 202 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -19 201 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -14 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -7 201 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -4 202 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned -15 201 7 run function rlk:room/prop/sf_tree_b
return 3
