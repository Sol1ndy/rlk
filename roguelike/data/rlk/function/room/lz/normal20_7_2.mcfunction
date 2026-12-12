# 구역 건설 (normal20_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -29 200 35 -28 200 37 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -52 200 21 -51 200 22 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 204 27 -60 204 29 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 201 24 -60 210 24 minecraft:oak_log
execute if score #zs room matches 3 run fill -60 205 24 -60 206 26 minecraft:stone
execute if score #zs room matches 3 run fill -60 204 22 -60 205 26 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 33 -60 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 201 35 -60 203 36 minecraft:cobblestone
execute if score #zs room matches 3 run fill -59 208 20 -59 209 20 minecraft:moss_block
execute if score #zs room matches 3 run fill -55 201 20 -50 202 20 minecraft:stone
execute if score #zs room matches 3 run fill -58 201 20 -58 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill -56 205 39 -52 207 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -43 201 39 -43 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill -54 209 39 -52 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -21 201 29 -21 202 31 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 209 20 -21 210 22 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 206 25 -21 207 29 minecraft:stone
execute if score #zs room matches 3 run fill -21 209 34 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -30 209 20 -30 210 20 minecraft:stone
execute if score #zs room matches 3 run fill -38 201 20 -33 202 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -36 209 20 -35 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 203 20 -40 206 20 minecraft:moss_block
execute if score #zs room matches 3 run fill -31 201 39 -31 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill -35 206 39 -35 206 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -36 203 39 -36 206 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 39 -36 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 201 39 -33 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 3 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 3 run fill -44 201 21 -44 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 21 -39 201 21 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 21 -23 201 23 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 22 -39 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 23 -32 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 24 -33 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 25 -40 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 25 -34 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 25 -26 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -46 201 26 -45 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 26 -28 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 27 -32 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -29 201 27 -29 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 31 -30 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 21 -41 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill -43 202 21 -41 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 21 -24 201 22 minecraft:dirt
execute if score #zs room matches 3 run fill -24 202 21 -24 202 22 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 22 -40 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill -40 202 22 -40 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 25 -28 201 25 minecraft:dirt
execute if score #zs room matches 3 run fill -32 202 25 -28 202 25 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 26 -29 201 26 minecraft:dirt
execute if score #zs room matches 3 run fill -32 202 26 -29 202 26 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 27 -30 201 30 minecraft:dirt
execute if score #zs room matches 3 run fill -31 202 27 -30 202 30 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 23 -24 201 23 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -24 202 23 -24 202 23 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 21 -28 202 21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -30 203 21 -28 203 21 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 24 -31 202 24 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -31 203 24 -31 203 24 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 21 -31 202 23 minecraft:stone
execute if score #zs room matches 3 run fill -31 203 21 -31 203 23 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 21 -25 202 24 minecraft:stone
execute if score #zs room matches 3 run fill -27 203 21 -25 203 24 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 22 -28 202 24 minecraft:stone
execute if score #zs room matches 3 run fill -30 203 22 -28 203 24 minecraft:podzol
execute if score #zs room matches 3 run fill -52 201 28 -52 205 29 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -52 206 28 -52 206 29 minecraft:podzol
execute if score #zs room matches 3 run fill -51 201 28 -51 205 29 minecraft:stone
execute if score #zs room matches 3 run fill -51 206 28 -51 206 29 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 38 -31 205 38 minecraft:stone
execute if score #zs room matches 3 run fill -36 206 38 -31 206 38 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 34 -30 206 35 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -30 207 34 -30 207 35 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 34 -31 206 35 minecraft:stone
execute if score #zs room matches 3 run fill -31 207 34 -31 207 35 minecraft:podzol
execute if score #zs room matches 3 positioned -27 201 28 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 3 positioned -52 201 34 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 3 positioned -54 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -34 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -44 201 31 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -52 201 37 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -53 201 37 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -48 201 27 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -40 203 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -35 201 21 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -56 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -51 201 23 run function rlk:room/prop/f_moss
return 4
