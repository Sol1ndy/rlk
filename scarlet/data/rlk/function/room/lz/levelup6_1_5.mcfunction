# 구역 건설 (levelup6_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 2 200 -3 6 200 0 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 12 200 -14 13 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 9 200 8 12 200 11 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 2 200 -8 3 200 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 -6 0 210 -5 minecraft:stone
execute if score #zs room matches 3 run fill 0 209 -18 0 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 -16 0 202 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 209 -5 19 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 206 -3 19 209 -1 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 19 209 -11 19 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 207 -20 17 210 -20 minecraft:stone
execute if score #zs room matches 3 run fill 14 210 -20 16 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 204 -20 2 205 -20 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 13 209 -20 16 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 210 -20 12 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 206 -20 8 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 206 10 0 206 10 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 0 201 5 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 209 13 0 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 14 0 210 17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 8 0 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 2 0 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 5 19 210 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 208 9 19 209 9 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 6 19 210 10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 4 19 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 8 19 203 12 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 14 19 210 17 minecraft:stone
execute if score #zs room matches 4 run fill 14 202 19 16 205 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 16 202 19 16 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 209 19 1 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 16 209 19 19 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 201 19 2 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 12 210 19 16 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 14 201 -10 18 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -9 15 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -9 18 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -8 14 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -1 18 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 0 17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 3 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 7 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 8 5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 12 1 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 14 3 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -9 16 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -9 16 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -8 15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -8 15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -8 18 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -8 18 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -6 14 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -6 14 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -1 17 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -1 17 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 8 4 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 8 4 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 9 2 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 9 2 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 11 4 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 11 4 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 12 2 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 12 2 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -1 1 205 1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 206 -1 1 206 1 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 14 4 206 16 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 4 207 14 4 207 16 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 15 3 206 15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 207 15 3 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 15 5 206 15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 5 207 15 5 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 9 4 207 10 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 208 9 4 208 10 minecraft:podzol
execute if score #zs room matches 4 positioned 7 201 -6 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 4 positioned 16 201 -15 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 15 201 9 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 5 201 -9 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 10 201 -6 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 4 201 -4 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 14 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 3 202 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 15 201 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 3 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 14 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 16 201 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 8 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 7 201 7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 6 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 5 202 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 4 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 18 201 7 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 15 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 6 201 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 16 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 13 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 15 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 8 201 -1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 10 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 6 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 5 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 run setblock 1 207 -1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 207 0 minecraft:fern keep
execute if score #zs room matches 4 run setblock 1 207 1 minecraft:fern keep
execute if score #zs room matches 4 run setblock 3 209 10 minecraft:fern keep
execute if score #zs room matches 4 run setblock 4 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 208 14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 208 15 minecraft:fern keep
execute if score #zs room matches 4 run setblock 5 208 15 minecraft:jungle_leaves[persistent=true] keep
return 5
