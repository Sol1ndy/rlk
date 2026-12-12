# 구역 건설 (first6_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 33 200 -32 34 200 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill 27 200 -33 31 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 -33 20 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -34 20 210 -34 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 202 -35 20 205 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 -34 20 210 -31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -27 39 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -27 39 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -28 39 203 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 210 -30 39 210 -28 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 210 -40 29 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 209 -40 27 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 210 -40 34 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 201 -40 28 210 -40 minecraft:jungle_log
execute if score #zs room matches 2 run fill 22 207 -40 27 208 -40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 26 210 -21 30 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 208 -21 34 208 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 36 210 -21 37 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 209 -21 28 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -21 39 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 209 -21 29 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 26 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 35 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -38 25 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -38 35 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 -37 24 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -37 36 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -34 25 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -34 35 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 28 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -38 28 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -38 34 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 32 202 -38 34 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -37 27 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -37 27 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -37 34 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -37 34 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -36 25 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 -36 25 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -36 35 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -36 35 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -38 31 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 29 203 -38 31 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -37 28 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 203 -37 28 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -37 32 202 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 32 203 -37 32 203 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -39 38 206 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 38 207 -39 38 207 -37 minecraft:podzol
execute if score #zs room matches 2 positioned 21 201 -34 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 29 201 -26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 38 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 21 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 36 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 36 201 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 28 201 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 32 203 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 34 203 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 24 201 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 run setblock 38 208 -39 minecraft:jungle_leaves[persistent=true] keep
return 3
