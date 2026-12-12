# 구역 건설 (root6_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -32 -4 200 -29 minecraft:packed_mud
execute if score #zs room matches 2 run fill -10 200 -31 -6 200 -30 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 201 -36 -20 210 -36 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 209 -33 -20 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -33 -20 208 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -25 -20 210 -25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 201 -39 -20 210 -39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 -26 -1 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -33 -1 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 -30 -1 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -28 -1 210 -28 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 -38 -1 209 -37 minecraft:andesite
execute if score #zs room matches 2 run fill -11 201 -40 -11 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 209 -40 -17 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 206 -40 -17 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 208 -40 -9 210 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -8 201 -40 -8 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -7 210 -40 -4 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 209 -21 -15 209 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 207 -21 -6 207 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 209 -21 -14 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 210 -21 -16 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -21 -5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 201 -21 -7 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -39 -9 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -39 -4 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -38 -10 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -38 -3 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -37 -11 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -37 -3 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -35 -15 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -35 -6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -34 -4 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -33 -18 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -27 -19 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -39 -6 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -39 -6 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -38 -9 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -38 -9 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -38 -5 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -38 -5 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -37 -10 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -10 202 -37 -10 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -37 -4 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -37 -4 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -34 -18 201 -34 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -34 -18 202 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -33 -19 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -33 -19 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -38 -11 206 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 207 -38 -11 207 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -39 -11 206 -39 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -13 207 -39 -11 207 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -38 -13 206 -38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -13 207 -38 -13 207 -38 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -4 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 202 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -7 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 202 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -13 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 208 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -11 208 -38 minecraft:cherry_leaves[persistent=true] keep
return 3
