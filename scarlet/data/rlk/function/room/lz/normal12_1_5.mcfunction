# 구역 건설 (normal12_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 1 -14 200 3 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 202 0 -20 203 1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 208 5 -20 210 9 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 5 -20 210 5 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 210 11 -20 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 9 -20 209 12 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 11 -20 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 5 -1 208 9 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -1 201 16 -1 210 16 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 201 11 -1 201 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 209 18 -1 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 8 -1 210 9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 11 -1 210 15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 208 0 -1 209 0 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -10 201 0 -10 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill -9 210 0 -5 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 0 -20 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 204 0 -4 207 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -16 205 0 -13 207 0 minecraft:stone
execute if score #zs room matches 2 run fill -16 210 19 -15 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 207 19 -8 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -16 204 19 -16 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 210 19 -9 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 7 -2 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 8 -5 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 9 -18 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 10 -19 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 10 -15 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 11 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 12 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 16 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 17 -16 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 18 -17 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 8 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 8 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 11 -17 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 11 -17 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 12 -16 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 12 -16 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 2 positioned -16 203 15 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -15 201 3 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -16 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -7 201 18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -8 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 203 11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -11 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -17 202 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -6 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -9 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -6 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -14 201 12 run function rlk:room/prop/p_litter
return 3
