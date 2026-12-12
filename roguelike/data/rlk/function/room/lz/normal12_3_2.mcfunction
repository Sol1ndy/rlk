# 구역 건설 (normal12_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -28 200 -23 -27 200 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -36 200 -33 -35 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -29 200 -9 -26 200 -8 minecraft:moss_block
execute if score #zs room matches 3 run fill -35 200 -11 -31 200 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -31 200 -4 -28 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -29 200 -39 -28 200 -36 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 208 -33 -40 210 -30 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 204 -35 -21 206 -32 minecraft:stone
execute if score #zs room matches 3 run fill -21 204 -36 -21 205 -36 minecraft:stone
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 204 -27 -21 207 -24 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 210 -36 -21 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 206 -40 -30 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -27 209 -40 -25 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 -40 -35 201 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -40 207 -10 -40 207 -8 minecraft:stone
execute if score #zs room matches 3 run fill -40 210 -17 -40 210 -16 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -40 202 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 207 -20 -40 208 -17 minecraft:stone
execute if score #zs room matches 3 run fill -40 202 -14 -40 203 -11 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -8 -40 202 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 -6 -21 210 -6 minecraft:oak_log
execute if score #zs room matches 3 run fill -21 201 -13 -21 201 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 204 -6 -21 204 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 204 -20 -21 204 -15 minecraft:moss_block
execute if score #zs room matches 3 run fill -31 201 -1 -30 203 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -26 201 -1 -26 202 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 209 -1 -35 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 201 -1 -33 210 -1 minecraft:oak_log
execute if score #zs room matches 3 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -38 201 -27 -34 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -26 -39 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -26 -32 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 -25 -34 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -24 -35 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 -24 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 -23 -22 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -25 -35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -25 -35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -24 -36 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -24 -36 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -21 -37 201 -20 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -21 -37 202 -20 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -19 -37 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -19 -37 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -28 -25 205 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -26 206 -28 -25 206 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -29 -25 205 -29 minecraft:stone
execute if score #zs room matches 3 run fill -26 206 -29 -25 206 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -22 -37 207 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 208 -22 -37 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -25 -37 207 -23 minecraft:stone
execute if score #zs room matches 4 run fill -39 208 -25 -37 208 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -30 186 -40 -21 199 -33 minecraft:stone
execute if score #zs room matches 5 run fill -29 186 -34 -21 199 -32 minecraft:stone
execute if score #zs room matches 5 run fill -29 186 -39 -22 186 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 187 -39 -22 188 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 189 -39 -22 201 -34 minecraft:air
execute if score #zs room matches 5 run fill -28 186 -33 -22 186 -33 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 187 -33 -22 188 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 189 -33 -22 201 -33 minecraft:air
execute if score #zs room matches 5 positioned -36 202 -18 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -32 201 -15 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned -35 201 -34 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned -37 201 -9 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -32 201 -9 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -39 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -23 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -28 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -24 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -37 203 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -22 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -37 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -38 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -27 201 -10 run function rlk:room/prop/f_flower
return 6
