# 구역 건설 (normal8_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -52 9 200 -50 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 -57 0 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -57 0 209 -56 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -47 0 210 -47 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 201 -54 0 204 -52 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -55 0 210 -55 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 209 -47 19 210 -44 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -41 19 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -50 19 201 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 8 210 -60 9 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 209 -60 16 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 205 -41 2 206 -41 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 1 210 -41 4 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 209 -41 6 210 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -59 5 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -57 6 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -52 18 201 -51 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -50 15 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -47 18 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -50 18 201 -48 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -50 18 202 -48 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -57 9 206 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 8 207 -57 9 207 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -56 9 206 -56 minecraft:stone
execute if score #zs room matches 2 run fill 8 207 -56 9 207 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 7 186 -45 19 199 -41 minecraft:stone
execute if score #zs room matches 3 run fill 8 186 -44 18 186 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 8 187 -44 18 188 -42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 189 -44 18 201 -42 minecraft:air
execute if score #zs room matches 3 positioned 5 201 -44 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 3 positioned 16 201 -57 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 3 positioned 1 202 -59 run function rlk:room/prop/sf_rock
execute if score #zs room matches 3 positioned 18 203 -48 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 7 201 -59 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned 1 201 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 8 201 -50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 8 201 -45 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned 13 201 -45 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned 15 201 -59 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 8 201 -52 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned 6 201 -43 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 run setblock 9 208 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 9 208 -56 minecraft:fern keep
execute if score #zs room matches 4 positioned 13 201 -57 run function rlk:room/prop/sf_tree
execute if score #zs room matches 4 positioned 12 201 -55 run function rlk:room/prop/sf_mush_red
return 4
