# 구역 건설 (first9_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 13 -37 200 16 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 2 -40 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 10 -40 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 202 17 -40 205 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -40 209 9 -40 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 10 -40 202 11 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -21 210 12 -21 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 10 -21 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 8 -21 202 8 minecraft:diorite
execute if score #zs room matches 2 run fill -21 201 4 -21 202 8 minecraft:prismarine
execute if score #zs room matches 2 run fill -31 208 0 -28 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -29 206 0 -25 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill -25 209 0 -21 210 0 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -31 206 0 -28 206 0 minecraft:diorite
execute if score #zs room matches 2 run fill -25 209 0 -25 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 209 19 -27 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 19 -34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 210 19 -32 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -22 210 19 -21 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 17 -34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -26 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 18 -33 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 16 -28 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 16 -28 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 17 -33 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 17 -33 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 17 -27 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 17 -27 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 9 -36 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 10 -37 186 18 minecraft:clay
execute if score #zs room matches 3 run fill -39 187 10 -37 188 18 minecraft:water
execute if score #zs room matches 3 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 run fill -36 199 5 -35 199 7 minecraft:clay
execute if score #zs room matches 3 run fill -36 200 5 -35 200 7 minecraft:water
execute if score #zs room matches 3 run fill -37 199 6 -37 199 7 minecraft:clay
execute if score #zs room matches 3 run fill -37 200 6 -37 200 7 minecraft:water
execute if score #zs room matches 3 run fill -25 199 16 -22 199 18 minecraft:clay
execute if score #zs room matches 3 run fill -25 200 16 -22 200 18 minecraft:water
execute if score #zs room matches 3 run fill -36 200 4 -36 200 4 minecraft:sand
execute if score #zs room matches 3 run fill -37 200 5 -37 200 5 minecraft:sand
execute if score #zs room matches 3 run fill -34 200 5 -34 200 5 minecraft:sand
execute if score #zs room matches 3 run fill -38 200 7 -38 200 7 minecraft:sand
execute if score #zs room matches 3 run setblock -36 200 5 minecraft:seagrass
execute if score #zs room matches 3 run setblock -36 200 7 minecraft:seagrass
execute if score #zs room matches 3 run setblock -24 200 17 minecraft:seagrass
execute if score #zs room matches 3 run setblock -23 200 17 minecraft:seagrass
execute if score #zs room matches 3 positioned -32 203 16 run function rlk:room/prop/fo_crates
execute if score #zs room matches 3 positioned -29 201 4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned -36 201 13 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned -39 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned -30 203 18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 3 positioned -27 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -33 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -27 202 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -32 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -35 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -31 203 18 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -34 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -22 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -33 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -37 201 15 run function rlk:room/prop/p_grass
return 4
