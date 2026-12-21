# 구역 건설 (levelup8_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -30 200 -7 -29 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -28 200 -9 -27 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 209 -18 -40 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -11 -40 210 -8 minecraft:stone
execute if score #zs room matches 2 run fill -40 209 -15 -40 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 -18 -40 207 -18 minecraft:stone
execute if score #zs room matches 2 run fill -21 205 -14 -21 206 -9 minecraft:stone
execute if score #zs room matches 2 run fill -21 204 -14 -21 204 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 210 -13 -21 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 -15 -21 208 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -36 210 -20 -35 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 208 -20 -26 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -31 207 -20 -30 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -29 201 -20 -29 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -27 207 -20 -25 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -33 201 -20 -28 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -24 201 -1 -24 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -39 201 -1 -39 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -32 202 -1 -30 204 -1 minecraft:stone
execute if score #zs room matches 2 run fill -25 209 -1 -22 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 210 -1 -24 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -1 -39 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -28 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -18 -39 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -15 -29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -37 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -13 -36 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -19 -36 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -19 -36 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -19 -29 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -19 -29 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -18 -37 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -18 -37 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -18 -29 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 -18 -29 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -16 -30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -16 -30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -19 -31 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -35 203 -19 -31 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -18 -36 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -36 203 -18 -36 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -18 -30 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -30 203 -18 -30 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -17 -31 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 203 -17 -31 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -17 -34 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -35 208 -17 -34 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -22 201 -12 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -32 202 -15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -27 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -22 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -34 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -37 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -25 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -36 203 -15 run function rlk:room/prop/f_grass
return 3
