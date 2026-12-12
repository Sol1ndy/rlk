# 구역 건설 (boss3_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -5 -7 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 209 -2 -20 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -13 -20 210 -9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 -9 -20 209 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 209 -13 -20 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -6 -1 210 -3 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 -6 -1 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -19 -1 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 201 -20 -4 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -14 206 -20 -11 209 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -14 205 -20 -9 207 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -10 201 -20 -10 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill -17 209 -20 -14 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 210 -20 -19 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 206 -1 -5 207 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -13 201 -1 -9 204 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -2 209 -1 -2 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 -17 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -15 201 -3 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -17 203 -13 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned -16 201 -6 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -11 201 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -18 203 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -10 201 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -7 201 -3 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -7 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -3 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -18 202 -18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -17 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -6 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -4 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -7 201 -5 run function rlk:room/prop/sf_flower
return 3
