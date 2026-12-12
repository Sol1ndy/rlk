# 구역 건설 (normal11_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 26 -38 200 28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -29 200 32 -25 200 33 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 201 22 -40 210 22 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 204 33 -40 205 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 201 31 -40 201 32 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 35 -40 210 35 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 38 -40 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 31 -40 210 31 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 209 32 -21 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 204 32 -21 206 37 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 32 -21 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 203 37 -21 206 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 210 20 -23 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 208 20 -25 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -28 209 20 -24 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 20 -33 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 204 20 -23 205 20 minecraft:stone
execute if score #zs room matches 2 run fill -38 210 39 -38 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 209 39 -31 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 204 39 -35 206 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -29 201 35 -27 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 36 -22 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 38 -30 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -34 207 38 -30 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -39 201 27 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned -22 201 23 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -28 202 35 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -25 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -37 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -30 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -26 202 38 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -32 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -34 201 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -37 201 28 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -37 201 34 run function rlk:room/prop/f_tree_a
return 3
