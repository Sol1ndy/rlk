# 구역 건설 (root6_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -31 -12 200 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 200 -31 -14 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 208 -30 -20 208 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 -23 -20 207 -22 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 -37 -20 210 -34 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -38 -20 201 -36 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -29 -1 206 -28 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 201 -33 -1 210 -33 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 209 -31 -1 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 -30 -1 209 -29 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -32 -1 210 -32 minecraft:oak_log
execute if score #zs room matches 2 run fill -17 206 -40 -15 209 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 205 -40 -5 208 -40 minecraft:stone
execute if score #zs room matches 2 run fill -3 210 -40 -1 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 201 -40 -14 202 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 201 -40 -17 203 -40 minecraft:stone
execute if score #zs room matches 2 run fill -18 201 -21 -16 201 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 201 -21 -12 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 202 -21 -8 204 -21 minecraft:stone
execute if score #zs room matches 2 run fill -6 201 -21 -3 202 -21 minecraft:stone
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
execute if score #zs room matches 2 run fill -12 201 -38 -11 206 -38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 207 -38 -11 207 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -39 -11 206 -39 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -39 -11 207 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -38 -13 206 -38 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -38 -13 207 -38 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 -36 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -14 201 -28 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -8 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -18 201 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -17 201 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -8 203 -38 run function rlk:room/prop/f_flower
return 3
