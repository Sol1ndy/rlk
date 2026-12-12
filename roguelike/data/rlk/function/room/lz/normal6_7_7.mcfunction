# 구역 건설 (normal6_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 48 200 -30 50 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 48 200 -30 52 200 -27 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 -32 40 210 -31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -35 40 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -34 40 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 204 -33 40 206 -30 minecraft:prismarine
execute if score #zs room matches 2 run fill 40 209 -39 40 210 -37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 -32 40 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 -40 59 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 -32 59 210 -31 minecraft:diorite
execute if score #zs room matches 2 run fill 59 208 -39 59 210 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 -25 59 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 -34 59 204 -33 minecraft:diorite
execute if score #zs room matches 2 run fill 59 203 -26 59 204 -21 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 51 202 -40 55 204 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 45 205 -40 48 205 -40 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 51 210 -40 54 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 41 206 -40 42 206 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 45 205 -40 48 207 -40 minecraft:diorite
execute if score #zs room matches 2 run fill 50 210 -40 51 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 52 202 -21 55 202 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill 43 205 -21 43 205 -21 minecraft:diorite
execute if score #zs room matches 2 run fill 52 210 -21 54 210 -21 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 2 run fill 50 199 -36 52 199 -35 minecraft:clay
execute if score #zs room matches 2 run fill 50 200 -36 52 200 -35 minecraft:water
execute if score #zs room matches 2 run fill 56 199 -35 58 199 -34 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 -35 58 200 -34 minecraft:water
execute if score #zs room matches 2 run fill 58 199 -33 58 199 -28 minecraft:clay
execute if score #zs room matches 2 run fill 58 200 -33 58 200 -28 minecraft:water
execute if score #zs room matches 2 run fill 49 200 -37 49 200 -37 minecraft:sand
execute if score #zs room matches 2 run fill 52 200 -37 53 200 -37 minecraft:sand
execute if score #zs room matches 2 run fill 55 200 -36 58 200 -36 minecraft:sand
execute if score #zs room matches 2 run fill 49 200 -35 49 200 -35 minecraft:sand
execute if score #zs room matches 2 run fill 55 200 -35 55 200 -34 minecraft:sand
execute if score #zs room matches 2 run fill 58 200 -27 58 200 -27 minecraft:sand
execute if score #zs room matches 2 positioned 44 203 -36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned 44 201 -22 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 45 202 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 56 201 -27 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 42 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 55 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 57 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 57 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 52 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 50 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 55 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 51 201 -22 run function rlk:room/prop/fo_flower
return 3
