# 구역 건설 (levelup3_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -30 -5 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -18 200 -26 -16 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 -31 -18 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -18 200 -35 -17 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 -35 -20 207 -30 minecraft:stone
execute if score #zs room matches 2 run fill -20 205 -29 -20 207 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -39 -20 204 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 209 -27 -20 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -37 -20 207 -36 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -35 -20 210 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 201 -35 -1 210 -35 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 -26 -1 210 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -25 -1 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -36 -1 210 -36 minecraft:oak_log
execute if score #zs room matches 2 run fill -9 205 -40 -6 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 210 -40 -5 210 -40 minecraft:stone
execute if score #zs room matches 2 run fill -17 209 -40 -12 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 201 -40 -5 201 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -16 210 -40 -13 210 -40 minecraft:stone
execute if score #zs room matches 2 run fill -6 207 -40 -6 208 -40 minecraft:stone
execute if score #zs room matches 2 run fill -16 210 -21 -14 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 201 -21 -15 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill -5 210 -21 -5 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 203 -21 -10 205 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -26 -4 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -25 -6 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -25 -4 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -23 -16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -25 -5 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -25 -5 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -6 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -6 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -23 -14 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -23 -14 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -6 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -6 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -23 -7 202 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -13 203 -23 -7 203 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -22 -7 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -7 203 -22 -7 203 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -22 -8 207 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 208 -22 -8 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 -39 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned -2 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -14 201 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -10 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -3 201 -26 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -10 201 -26 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -16 201 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -14 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -12 201 -37 run function rlk:room/prop/f_tree_b
return 3
