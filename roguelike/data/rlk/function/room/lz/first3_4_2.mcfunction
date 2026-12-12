# 구역 건설 (first3_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -38 200 -7 -37 200 -6 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -35 200 -19 -32 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 201 -12 -40 203 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 202 -11 -40 202 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 205 -17 -40 205 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -4 -40 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 205 -3 -21 208 -3 minecraft:stone
execute if score #zs room matches 2 run fill -21 203 -8 -21 205 -4 minecraft:stone
execute if score #zs room matches 2 run fill -21 202 -9 -21 202 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -13 -21 203 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -39 206 -20 -39 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -24 210 -20 -21 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -34 209 -20 -29 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 201 -20 -33 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -26 201 -20 -22 202 -20 minecraft:stone
execute if score #zs room matches 2 run fill -36 210 -20 -35 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 201 -1 -32 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -27 201 -1 -27 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -32 201 -1 -32 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -27 210 -1 -25 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -37 201 -1 -37 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -29 206 -16 minecraft:stone
execute if score #zs room matches 2 run fill -30 207 -17 -29 207 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -27 208 -19 -25 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -19 -22 207 -19 minecraft:stone
execute if score #zs room matches 2 run fill -24 208 -19 -22 208 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -28 201 -3 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -36 201 -15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -37 201 -14 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -25 201 -15 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -24 201 -7 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -33 201 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -37 201 -13 run function rlk:room/prop/f_grass
return 3
