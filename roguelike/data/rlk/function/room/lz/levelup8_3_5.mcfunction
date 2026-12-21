# 구역 건설 (levelup8_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 -13 -50 200 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -51 200 -6 -50 200 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 205 -8 -60 208 -7 minecraft:stone
execute if score #zs room matches 2 run fill -60 201 -10 -60 210 -10 minecraft:jungle_log
execute if score #zs room matches 2 run fill -60 201 -10 -60 204 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -60 209 -12 -60 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 201 -3 -41 204 -2 minecraft:stone
execute if score #zs room matches 2 run fill -41 209 -6 -41 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -17 -41 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -19 -41 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -15 -41 210 -13 minecraft:stone
execute if score #zs room matches 2 run fill -44 204 -20 -43 207 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -52 202 -20 -49 202 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -55 205 -20 -54 205 -20 minecraft:stone
execute if score #zs room matches 2 run fill -55 210 -20 -50 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -55 210 -20 -55 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -54 207 -1 -51 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill -51 209 -1 -50 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -51 201 -1 -51 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill -49 209 -1 -44 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -49 209 -1 -44 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -43 201 -1 -43 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -5 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -55 201 -7 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -55 201 -13 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -44 201 -12 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned -57 201 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -45 201 -9 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -59 201 -13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -43 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -42 202 -5 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -55 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -42 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -56 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -58 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -53 201 -16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -45 201 -12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -57 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -42 201 -10 run function rlk:room/prop/sf_fern
return 3
