# 구역 건설 (levelup5_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -21 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -60 -1 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 201 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 7 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -19 200 -51 -18 200 -49 minecraft:rooted_dirt
execute if score #zs room matches 9 run fill -40 203 -46 -40 203 -41 minecraft:stone
execute if score #zs room matches 10 run fill -40 204 -57 -40 205 -56 minecraft:moss_block
execute if score #zs room matches 11 run fill -40 208 -51 -40 209 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 12 run fill -40 207 -50 -40 208 -48 minecraft:cobblestone
execute if score #zs room matches 13 run fill -40 209 -60 -40 210 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 14 run fill -40 201 -59 -40 210 -59 minecraft:oak_log
execute if score #zs room matches 15 run fill -28 210 -60 -24 210 -60 minecraft:cobblestone
execute if score #zs room matches 15 run fill -36 210 -60 -32 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 15 run fill -28 201 -60 -28 210 -60 minecraft:oak_log
execute if score #zs room matches 15 run fill -34 201 -60 -34 210 -60 minecraft:oak_log
execute if score #zs room matches 15 run fill -32 203 -60 -29 204 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 15 run fill -39 204 -41 -34 204 -41 minecraft:stone
execute if score #zs room matches 15 run fill -33 203 -41 -33 204 -41 minecraft:stone
execute if score #zs room matches 15 run fill -25 201 -41 -25 210 -41 minecraft:oak_log
execute if score #zs room matches 15 run fill -28 202 -41 -24 202 -41 minecraft:moss_block
execute if score #zs room matches 15 run fill -25 207 -41 -24 210 -41 minecraft:moss_block
execute if score #zs room matches 15 run fill -1 207 -46 -1 210 -45 minecraft:stone
execute if score #zs room matches 15 run fill -1 209 -52 -1 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -1 205 -54 -1 205 -53 minecraft:stone
execute if score #zs room matches 15 run fill -1 201 -47 -1 210 -47 minecraft:oak_log
execute if score #zs room matches 15 run fill -1 201 -49 -1 210 -49 minecraft:oak_log
execute if score #zs room matches 15 run fill -1 203 -50 -1 203 -49 minecraft:stone
execute if score #zs room matches 15 run fill -10 210 -60 -9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -17 209 -60 -15 210 -60 minecraft:cobblestone
execute if score #zs room matches 15 run fill -17 202 -60 -15 203 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 15 run fill -13 210 -60 -12 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -2 209 -41 -1 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -14 208 -41 -10 208 -41 minecraft:moss_block
execute if score #zs room matches 15 run fill -14 210 -41 -11 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 15 run fill -11 201 -41 -11 210 -41 minecraft:oak_log
execute if score #zs room matches 15 run fill -12 201 -59 -8 201 -59 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -58 -12 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -58 -7 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -58 -2 201 -58 minecraft:podzol
execute if score #zs room matches 15 run fill -14 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -57 -6 201 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -14 201 -56 -14 201 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -56 -6 201 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -53 -13 201 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -12 201 -52 -12 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -52 -8 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -51 -32 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -11 201 -51 -9 201 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -48 -32 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -47 -33 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -31 201 -47 -29 201 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -46 -34 201 -46 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -46 -28 201 -46 minecraft:podzol
execute if score #zs room matches 15 run fill -29 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 15 run fill -28 201 -44 -28 201 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -37 201 -43 -36 201 -43 minecraft:podzol
execute if score #zs room matches 15 run fill -27 201 -43 -27 201 -43 minecraft:podzol
execute if score #zs room matches 15 run fill -36 201 -42 -36 201 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -11 201 -58 -9 201 -52 minecraft:dirt
execute if score #zs room matches 15 run fill -11 202 -58 -9 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -12 201 -57 -12 201 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -12 202 -57 -12 202 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -8 201 -57 -8 201 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -8 202 -57 -8 202 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -57 -2 201 -57 minecraft:dirt
execute if score #zs room matches 15 run fill -3 202 -57 -2 202 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -13 201 -56 -13 201 -54 minecraft:dirt
execute if score #zs room matches 15 run fill -13 202 -56 -13 202 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -56 -7 201 -55 minecraft:dirt
execute if score #zs room matches 15 run fill -7 202 -56 -7 202 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -52 -33 201 -52 minecraft:dirt
execute if score #zs room matches 15 run fill -33 202 -52 -33 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -46 -31 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -33 202 -46 -31 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -45 -34 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -34 202 -45 -34 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -45 -30 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -30 202 -45 -30 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -44 -35 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -35 202 -44 -35 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -29 201 -44 -29 201 -42 minecraft:dirt
execute if score #zs room matches 15 run fill -29 202 -44 -29 202 -42 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -52 -32 201 -52 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -32 202 -52 -32 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -57 -4 201 -57 minecraft:stone
execute if score #zs room matches 15 run fill -4 202 -57 -4 202 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -52 -34 201 -52 minecraft:stone
execute if score #zs room matches 15 run fill -34 202 -52 -34 202 -52 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -56 -2 202 -56 minecraft:dirt
execute if score #zs room matches 15 run fill -3 203 -56 -2 203 -56 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -53 -33 202 -53 minecraft:dirt
execute if score #zs room matches 15 run fill -33 203 -53 -33 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -56 -4 202 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -4 203 -56 -4 203 -56 minecraft:podzol
execute if score #zs room matches 15 run fill -34 201 -53 -34 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -34 203 -53 -34 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -32 201 -53 -32 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -32 203 -53 -32 203 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -3 201 -55 -2 203 -55 minecraft:dirt
execute if score #zs room matches 15 run fill -3 204 -55 -2 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -57 -28 203 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -35 204 -57 -28 204 -57 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -56 -34 203 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -35 204 -56 -34 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -56 -28 203 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -30 204 -56 -28 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -55 -4 203 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -4 204 -55 -4 204 -55 minecraft:podzol
execute if score #zs room matches 15 run fill -33 201 -56 -31 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -33 204 -56 -31 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -54 -34 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -35 204 -54 -34 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -30 201 -54 -28 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -30 204 -54 -28 204 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -4 201 -54 -2 204 -48 minecraft:dirt
execute if score #zs room matches 15 run fill -4 205 -54 -2 205 -48 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -53 -5 204 -48 minecraft:dirt
execute if score #zs room matches 15 run fill -6 205 -53 -5 205 -48 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -54 -5 204 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -6 205 -54 -5 205 -54 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -52 -7 204 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 15 run fill -7 205 -52 -7 205 -51 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -54 -7 204 -53 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -54 -7 205 -53 minecraft:podzol
execute if score #zs room matches 15 run fill -7 201 -50 -7 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -50 -7 205 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -6 201 -47 -2 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -6 205 -47 -2 205 -47 minecraft:podzol
execute if score #zs room matches 15 run fill -36 201 -46 -36 207 -44 minecraft:stone
execute if score #zs room matches 15 run fill -36 208 -46 -36 208 -44 minecraft:podzol
execute if score #zs room matches 15 run fill -37 201 -45 -37 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -37 208 -45 -37 208 -45 minecraft:podzol
execute if score #zs room matches 15 run fill -35 201 -45 -35 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -35 208 -45 -35 208 -45 minecraft:podzol
execute if score #zs room matches 15 run setblock -4 201 -58 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 202 -57 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 203 -56 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 204 -55 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 201 -58 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 202 -57 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 203 -56 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 204 -55 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 201 -58 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 202 -57 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 203 -56 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 204 -55 minecraft:mossy_cobblestone_stairs[facing=south]
execute if score #zs room matches 15 positioned -18 201 -59 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 15 positioned -14 201 -49 run function rlk:room/prop/f_stump
execute if score #zs room matches 15 positioned -16 201 -59 run function rlk:room/prop/f_flower
execute if score #zs room matches 15 positioned -34 203 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 15 positioned -21 201 -44 run function rlk:room/prop/f_moss
execute if score #zs room matches 15 positioned -17 201 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 15 positioned -12 201 -43 run function rlk:room/prop/f_petal
execute if score #zs room matches 15 positioned -15 201 -55 run function rlk:room/prop/f_grass
execute if score #zs room matches 15 positioned -19 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 15 positioned -30 202 -47 run function rlk:room/prop/f_moss
execute if score #zs room matches 15 positioned -27 201 -51 run function rlk:room/prop/f_moss
execute if score #zs room matches 16 positioned -37 201 -50 run function rlk:room/prop/f_tree_b
return 16
