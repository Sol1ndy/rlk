# 구역 건설 (levelup2_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -55 200 -25 -54 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -46 200 -39 -44 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -60 208 -37 -60 209 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 201 -33 -60 210 -33 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 207 -29 -41 208 -27 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -32 -41 201 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 209 -27 -41 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -55 203 -40 -50 206 -40 minecraft:stone
execute if score #zs room matches 2 run fill -57 209 -40 -57 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -56 209 -40 -56 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -49 201 -40 -49 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill -44 205 -40 -41 205 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -54 206 -21 -50 208 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -57 210 -21 -57 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -42 207 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -46 209 -21 -46 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -58 209 -21 -53 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -27 -56 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -26 -57 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -23 -58 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -34 -57 201 -33 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -34 -57 202 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -27 -57 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 -27 -57 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -26 -58 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 -26 -58 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -25 -59 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -25 -59 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -32 -57 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -32 -57 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -27 -58 202 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -27 -58 203 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -26 -59 202 -26 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -26 -59 203 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -39 -50 205 -38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -51 206 -39 -50 206 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -39 -52 205 -38 minecraft:stone
execute if score #zs room matches 2 run fill -54 206 -39 -52 206 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -37 -55 207 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -56 208 -37 -55 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -36 -55 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 -36 -55 208 -36 minecraft:podzol
execute if score #zs room matches 2 positioned -49 201 -35 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -48 201 -26 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -42 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -59 203 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -46 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -42 201 -35 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -48 201 -39 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -57 202 -25 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -47 201 -36 run function rlk:room/prop/f_tree_a
return 3
