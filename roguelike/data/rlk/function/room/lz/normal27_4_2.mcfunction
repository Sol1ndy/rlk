# 구역 건설 (normal27_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 34 200 -36 35 200 -34 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 200 -35 25 200 -34 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 201 -36 20 202 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -25 20 210 -25 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 209 -28 20 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -40 20 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 209 -38 39 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -40 39 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 206 -36 39 209 -32 minecraft:stone
execute if score #zs room matches 2 run fill 39 204 -37 39 206 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 -31 39 210 -26 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 207 -40 31 210 -40 minecraft:stone
execute if score #zs room matches 2 run fill 37 201 -40 37 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 26 201 -40 26 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 22 210 -40 22 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 208 -21 35 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 201 -21 33 202 -21 minecraft:stone
execute if score #zs room matches 2 run fill 25 201 -21 29 202 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 33 202 -35 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 21 201 -22 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 34 201 -25 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 34 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 32 201 -31 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 34 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 31 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 28 203 -38 run function rlk:room/prop/f_grass
return 3
