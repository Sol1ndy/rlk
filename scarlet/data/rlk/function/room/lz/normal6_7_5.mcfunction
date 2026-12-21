# 구역 건설 (normal6_7, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 -31 44 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 41 200 -30 44 200 -27 minecraft:packed_mud
execute if score #zs room matches 2 run fill 50 200 -35 51 200 -32 minecraft:packed_mud
execute if score #zs room matches 2 run fill 52 200 -28 53 200 -26 minecraft:packed_mud
execute if score #zs room matches 2 run fill 40 209 -40 40 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 -23 40 210 -23 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 204 -27 40 207 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 209 -27 40 210 -24 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 -37 40 210 -37 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 209 -35 40 210 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 -35 59 210 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 -38 59 210 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 202 -40 59 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 209 -26 59 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 210 -40 54 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 205 -40 54 207 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 45 209 -40 47 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 40 209 -40 42 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 56 209 -21 59 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 201 -21 51 210 -21 minecraft:jungle_log
execute if score #zs room matches 2 run fill 43 209 -21 48 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 201 -39 41 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -39 48 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -38 48 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -35 41 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -35 47 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -34 45 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -33 42 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -26 44 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -25 41 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -25 43 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -39 46 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -39 46 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -38 41 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -38 41 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -38 47 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 47 202 -38 47 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -35 45 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -35 45 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -25 42 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -25 42 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -24 41 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -24 41 202 -22 minecraft:podzol
execute if score #zs room matches 2 positioned 46 203 -37 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 43 202 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 53 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 48 201 -28 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 58 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 49 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 57 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 46 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 55 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 50 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 55 201 -35 run function rlk:room/prop/sf_tree
return 3
