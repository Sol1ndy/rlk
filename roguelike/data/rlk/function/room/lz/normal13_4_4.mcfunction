# 구역 건설 (normal13_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -57 200 -32 -56 200 -31 minecraft:packed_mud
execute if score #zs room matches 4 run fill -6 200 -31 -3 200 -28 minecraft:gravel
execute if score #zs room matches 4 run fill -60 206 -30 -60 207 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 -27 -60 210 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 204 -25 -60 205 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 205 -34 -60 207 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 202 -26 -60 205 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -58 207 -40 -54 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -55 208 -40 -52 209 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 210 -40 -57 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -51 201 -40 -51 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -47 210 -40 -42 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -45 204 -40 -45 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 -21 -58 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 208 -21 -55 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -50 203 -21 -46 204 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -46 204 -21 -41 206 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -32 201 -40 -29 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 204 -40 -28 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 204 -40 -21 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 201 -21 -22 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -38 205 -21 -33 208 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -38 203 -21 -36 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -37 206 -21 -37 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 208 -21 -24 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -31 205 -21 -26 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -39 -1 210 -39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 -31 -1 205 -26 minecraft:calcite
execute if score #zs room matches 4 run fill -1 206 -36 -1 209 -35 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -37 -1 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 -40 -14 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 206 -40 -13 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 201 -40 -10 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 204 -40 -19 206 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -15 209 -40 -14 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 204 -21 -5 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -15 210 -21 -10 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 210 -21 -15 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 -21 -15 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -2 209 -21 -1 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -52 201 -39 -52 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -39 -18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -38 -53 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -37 -54 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -36 -55 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -34 -25 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -34 -21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -33 -54 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -32 -53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -50 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -30 -24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -29 -48 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -29 -23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -28 -47 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -27 -46 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -26 -49 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -26 -45 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -23 -50 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -22 -52 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -39 -19 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -39 -19 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -37 -53 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -37 -53 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -37 -25 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -37 -25 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -36 -54 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -35 -21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -35 -21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -34 -22 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -34 -22 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -33 -24 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -33 -24 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -33 -22 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -30 -23 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -26 -48 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -26 -48 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -25 -47 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -25 -47 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -23 -49 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -23 -49 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -22 -50 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -22 -50 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 202 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -33 -23 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 205 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -37 206 -36 -37 206 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 205 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -38 206 -35 -38 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 205 -35 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 206 -35 -36 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -37 206 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -37 207 -29 -37 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -28 -38 206 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -38 207 -28 -38 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -25 206 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -26 207 -22 -25 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -29 -36 206 -28 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 207 -29 -36 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -22 -24 206 -22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -24 207 -22 -24 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 207 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -45 208 -31 -44 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -30 -44 207 -30 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -46 208 -30 -44 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -29 -45 207 -29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -46 208 -29 -45 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -30 -51 199 -25 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -26 -54 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -59 186 -29 -52 186 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -59 187 -29 -52 188 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 7 run fill -59 186 -25 -55 186 -22 minecraft:dirt
execute if score #zs room matches 7 run fill -59 187 -25 -55 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 7 positioned -47 201 -35 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 7 positioned -38 201 -22 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 7 positioned -13 201 -30 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -41 201 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -18 202 -36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -41 201 -37 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -7 201 -35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -51 201 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -38 201 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -36 201 -39 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -13 201 -35 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 7 positioned -23 202 -26 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -36 201 -24 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned -26 202 -39 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -27 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -18 201 -28 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -43 201 -34 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -24 203 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -44 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -14 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -28 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -53 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -46 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -24 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -10 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -34 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -49 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -58 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -20 203 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -35 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -58 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -33 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -8 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -19 202 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -33 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -30 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -16 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -8 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -28 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -10 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -29 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -42 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -41 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -22 203 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -20 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -41 201 -34 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 run setblock -46 209 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -46 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -44 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 208 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 207 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 207 -34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -36 208 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 208 -28 minecraft:cherry_leaves[persistent=true] keep
return 8
