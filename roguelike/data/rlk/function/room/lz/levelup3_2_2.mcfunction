# 구역 건설 (levelup3_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -37 200 -19 -33 200 -18 minecraft:moss_block
execute if score #zs room matches 3 run fill -24 200 16 -23 200 17 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -40 208 -11 -40 210 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 201 -6 -40 210 -6 minecraft:oak_log
execute if score #zs room matches 3 run fill -40 209 -12 -40 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 205 -13 -21 206 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 206 -11 -21 206 -8 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 205 -18 -21 206 -13 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -1 -21 201 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -33 207 -20 -31 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -34 204 -20 -34 207 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -29 205 -20 -26 206 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -26 201 -20 -22 202 -20 minecraft:stone
execute if score #zs room matches 3 run fill -31 207 -20 -28 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 205 1 -40 208 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 209 8 -40 210 9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 210 11 -40 210 11 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 0 -40 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 0 -40 210 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 208 4 -21 208 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 209 4 -21 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 202 12 -21 204 14 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 209 17 -21 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -26 209 19 -24 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -38 208 19 -35 208 19 minecraft:stone
execute if score #zs room matches 3 run fill -30 204 19 -29 204 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -16 -35 201 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -15 -38 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -15 -32 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -14 -39 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -31 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -13 -31 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -8 -39 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -8 -33 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -7 -34 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -5 -38 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -5 -35 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -5 -25 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 2 -36 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 3 -37 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 4 -39 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 13 -29 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 14 -39 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 14 -37 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 15 -38 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -14 -38 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -14 -38 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -14 -34 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -14 -34 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -13 -39 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -13 -39 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -13 -36 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -13 -36 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -13 -33 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -33 202 -13 -33 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -6 -26 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -26 202 -6 -26 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -5 -39 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -5 -39 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -4 -38 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -4 -38 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -3 -36 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -3 -36 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 2 -37 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 2 -37 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 14 -38 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 14 -38 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -6 -27 201 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -27 202 -6 -27 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -6 -25 201 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -25 202 -6 -25 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -11 -25 202 -7 minecraft:stone
execute if score #zs room matches 4 run fill -32 203 -11 -25 203 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -14 -37 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -37 208 -14 -37 208 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -5 -37 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -37 208 -5 -37 208 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -15 -36 207 -15 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -14 -36 207 -14 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 -14 -36 208 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -5 -36 207 -4 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 -5 -36 208 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -4 -37 207 -4 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 -4 -37 208 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -40 186 6 -30 199 11 minecraft:stone
execute if score #zs room matches 5 run fill -39 186 7 -31 186 10 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 187 7 -31 188 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 189 7 -31 201 10 minecraft:air
execute if score #zs room matches 5 positioned -24 201 -1 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -28 201 -16 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -39 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -24 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -33 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 203 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -37 202 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -38 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -29 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -32 204 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -25 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -38 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -23 201 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -33 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -23 201 -6 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -25 201 2 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -30 204 -9 run function rlk:room/prop/f_tree_b
return 6
