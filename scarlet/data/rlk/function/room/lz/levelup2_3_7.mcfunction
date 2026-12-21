# 구역 건설 (levelup2_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -35 -11 200 -33 minecraft:gravel
execute if score #zs room matches 2 run fill -11 200 -29 -10 200 -26 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 200 -33 -8 200 -31 minecraft:gravel
execute if score #zs room matches 2 run fill -20 205 -29 -20 207 -26 minecraft:calcite
execute if score #zs room matches 2 run fill -20 205 -40 -20 206 -38 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -20 210 -37 -20 210 -37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -33 -1 206 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -40 -1 208 -37 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 204 -34 -1 206 -31 minecraft:calcite
execute if score #zs room matches 2 run fill -1 207 -25 -1 209 -23 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -30 -1 209 -28 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 209 -25 -1 210 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 209 -40 -6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -16 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 205 -40 -6 205 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -19 210 -21 -16 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 209 -21 -4 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 206 -21 -15 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:calcite
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -14 199 -25 -12 199 -22 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 -25 -12 200 -22 minecraft:water
execute if score #zs room matches 2 run fill -15 200 -22 -15 200 -22 minecraft:sand
execute if score #zs room matches 2 run setblock -14 200 -24 minecraft:seagrass
execute if score #zs room matches 2 run setblock -13 200 -22 minecraft:seagrass
execute if score #zs room matches 2 positioned -14 201 -35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -7 201 -36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -15 201 -39 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -3 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 203 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -2 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -6 203 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 203 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -11 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -12 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -4 207 -39 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -2 207 -39 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -10 201 -36 run function rlk:room/prop/fo_tree
return 3
