# 구역 건설 (normal10_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -33 -8 200 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 200 -32 -9 200 -29 minecraft:calcite
execute if score #zs room matches 2 run fill -16 200 -35 -15 200 -32 minecraft:gravel
execute if score #zs room matches 2 run fill -20 210 -28 -20 210 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -40 -20 207 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 -29 -20 206 -28 minecraft:calcite
execute if score #zs room matches 2 run fill -20 207 -30 -20 207 -26 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -24 -1 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -35 -1 205 -30 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -39 -1 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -32 -1 205 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -36 -1 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 203 -40 -12 205 -40 minecraft:diorite
execute if score #zs room matches 2 run fill -20 201 -40 -17 202 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -4 210 -40 -2 210 -40 minecraft:diorite
execute if score #zs room matches 2 run fill -7 209 -40 -3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 201 -40 -7 202 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -7 202 -40 -6 205 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -9 203 -21 -5 203 -21 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -11 202 -21 -11 204 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -18 210 -21 -13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -11 199 -25 -7 199 -22 minecraft:clay
execute if score #zs room matches 2 run fill -11 200 -25 -7 200 -22 minecraft:water
execute if score #zs room matches 2 run fill -6 199 -24 -6 199 -22 minecraft:clay
execute if score #zs room matches 2 run fill -6 200 -24 -6 200 -22 minecraft:water
execute if score #zs room matches 2 run fill -5 199 -23 -2 199 -22 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -23 -2 200 -22 minecraft:water
execute if score #zs room matches 2 run setblock -11 200 -23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock -10 200 -24 minecraft:seagrass
execute if score #zs room matches 2 run setblock -3 200 -23 minecraft:seagrass
execute if score #zs room matches 2 positioned -17 204 -22 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -17 201 -37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -15 203 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -3 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -2 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -4 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -19 201 -26 run function rlk:room/prop/fo_flower
return 3
