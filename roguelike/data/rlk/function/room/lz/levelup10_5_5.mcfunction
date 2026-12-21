# 구역 건설 (levelup10_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 2 43 200 5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 47 200 7 49 200 9 minecraft:packed_mud
execute if score #zs room matches 2 run fill 40 209 0 40 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 3 40 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 7 40 210 11 minecraft:stone
execute if score #zs room matches 2 run fill 40 208 4 40 209 8 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 59 209 2 59 209 4 minecraft:stone
execute if score #zs room matches 2 run fill 59 204 13 59 206 17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 209 2 59 210 2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 201 0 42 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill 42 201 0 42 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 209 0 45 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 209 0 47 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 210 0 51 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 201 0 46 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill 47 209 19 52 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 206 19 58 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 53 206 19 55 208 19 minecraft:stone
execute if score #zs room matches 2 run fill 59 209 19 59 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 43 201 11 43 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 12 45 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 14 44 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 15 42 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 9 42 207 9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 208 9 42 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 10 41 207 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 208 10 41 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 14 42 207 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 42 208 14 42 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 10 42 207 13 minecraft:stone
execute if score #zs room matches 2 run fill 42 208 10 42 208 13 minecraft:podzol
execute if score #zs room matches 2 positioned 56 201 5 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned 45 201 5 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 55 201 9 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned 47 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 51 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 47 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 51 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 48 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 51 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 41 201 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 46 201 14 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 41 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 run setblock 41 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 41 209 10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 41 209 13 minecraft:fern keep
execute if score #zs room matches 2 run setblock 42 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 42 209 10 minecraft:fern keep
execute if score #zs room matches 2 run setblock 42 209 11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 42 209 12 minecraft:fern keep
execute if score #zs room matches 2 run setblock 42 209 14 minecraft:jungle_leaves[persistent=true] keep
return 3
