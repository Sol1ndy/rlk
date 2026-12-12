# 구역 건설 (normal25_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -42 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -42 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -46 200 -56 -43 200 -54 minecraft:gravel
execute if score #zs room matches 4 run fill -47 200 -32 -44 200 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 200 -34 -47 200 -33 minecraft:gravel
execute if score #zs room matches 4 run fill -58 200 -33 -55 200 -32 minecraft:packed_mud
execute if score #zs room matches 4 run fill -58 200 -32 -56 200 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 200 -56 -49 200 -55 minecraft:gravel
execute if score #zs room matches 4 run fill -60 207 -47 -60 208 -43 minecraft:calcite
execute if score #zs room matches 4 run fill -60 204 -60 -60 207 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 -57 -60 210 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 207 -46 -41 209 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -41 210 -44 -41 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 202 -50 -41 205 -50 minecraft:andesite
execute if score #zs room matches 4 run fill -41 206 -56 -41 207 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 210 -60 -50 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 208 -60 -52 210 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -46 203 -60 -46 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -56 205 -60 -52 205 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -30 -60 210 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 209 -23 -60 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -25 -60 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -36 -60 201 -35 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -27 -60 201 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -35 -60 202 -33 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 209 -37 -41 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 203 -37 -41 203 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 -28 -41 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 -40 -41 210 -38 minecraft:calcite
execute if score #zs room matches 4 run fill -41 207 -31 -41 209 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 209 -26 -41 209 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 205 -16 -60 207 -16 minecraft:calcite
execute if score #zs room matches 4 run fill -60 201 -20 -60 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 201 -15 -60 210 -15 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 202 -11 -41 204 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 -19 -41 210 -19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 201 -11 -41 210 -11 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 201 -18 -41 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 210 -3 -41 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 202 -1 -45 202 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -54 203 -1 -52 206 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -52 210 -1 -52 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -1 -60 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 210 -1 -42 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 210 -1 -42 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -42 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -51 201 -53 -49 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -51 -51 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -51 -49 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -47 -45 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -46 -50 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -46 -45 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -45 -44 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -43 -46 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -42 -49 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -40 -50 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -27 -55 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -25 -56 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -25 -46 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -24 -58 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -24 -45 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -22 -59 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -20 -53 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -19 -58 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -19 -46 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -18 -47 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -17 -57 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -17 -49 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -16 -50 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -14 -57 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -12 -55 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -11 -54 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -11 -47 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -10 -50 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -9 -51 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -9 -47 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -6 -55 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -6 -50 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -4 -48 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -4 -44 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -3 -45 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -51 -50 201 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -51 -50 202 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -47 -49 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -49 202 -47 -49 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -46 -48 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -46 -48 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -45 -50 201 -41 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -45 -50 202 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -45 -46 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -45 -46 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -25 -55 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -25 -55 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -24 -56 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -24 -56 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -24 -46 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -24 -46 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -23 -52 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -23 -52 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -23 -46 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 -23 -46 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -22 -58 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -22 -58 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -20 -51 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -20 -51 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -20 -47 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -20 -47 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -19 -53 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -19 -53 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -19 -48 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -19 -48 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -12 -57 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -12 -57 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -11 -56 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -11 -56 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -9 -48 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -9 -48 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -7 -50 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -7 -50 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -4 -47 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -4 -47 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -23 -47 202 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -51 203 -23 -47 203 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -20 -48 202 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -50 203 -20 -48 203 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -18 -53 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -55 203 -18 -53 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -17 -51 203 -17 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -56 204 -17 -51 204 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -16 -51 203 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -51 204 -16 -51 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -16 -52 203 -13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -56 204 -16 -52 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -29 -57 207 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -57 208 -29 -57 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -26 -57 207 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -57 208 -26 -57 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -9 -57 207 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -57 208 -9 -57 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -8 -58 207 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -59 208 -8 -58 208 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -45 -47 207 -44 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -48 208 -45 -47 208 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -29 -58 207 -26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 208 -29 -58 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -28 -57 207 -27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -57 208 -28 -57 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -9 -58 207 -9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 208 -9 -58 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -8 -57 207 -4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -57 208 -8 -57 208 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -6 -58 207 -4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 208 -6 -58 208 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -57 186 -60 -53 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill -57 186 -48 -53 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill -47 186 -41 -41 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill -56 186 -59 -54 186 -51 minecraft:dirt
execute if score #zs room matches 7 run fill -56 187 -59 -54 188 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -56 189 -59 -54 201 -51 minecraft:air
execute if score #zs room matches 7 run fill -56 186 -47 -54 186 -41 minecraft:dirt
execute if score #zs room matches 7 run fill -56 187 -47 -54 188 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -56 189 -47 -54 201 -41 minecraft:air
execute if score #zs room matches 8 run fill -46 186 -40 -42 186 -36 minecraft:dirt
execute if score #zs room matches 8 run fill -46 187 -40 -42 188 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -46 189 -40 -42 201 -36 minecraft:air
execute if score #zs room matches 8 positioned -47 201 -53 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 8 positioned -56 203 -22 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned -52 201 -10 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -57 201 -36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -47 201 -39 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned -57 201 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -56 201 -38 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -44 201 -50 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -44 201 -31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -45 201 -48 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -47 202 -10 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 8 positioned -59 202 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -46 202 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -57 201 -51 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 8 positioned -53 201 -44 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 8 positioned -49 202 -52 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned -51 202 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -43 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -55 202 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -55 202 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -55 202 -26 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -58 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -51 202 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -50 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -55 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -48 201 -59 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -57 203 -21 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -55 203 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -46 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -50 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -47 202 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -49 202 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -49 202 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -54 201 -58 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -42 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -52 201 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -53 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -47 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -59 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -52 201 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -50 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -58 202 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -54 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -54 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 run setblock -59 209 -28 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 209 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 209 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 209 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 209 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 209 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 209 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -58 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 209 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -58 209 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -57 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -57 209 -27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -57 209 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -57 209 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -57 209 -7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -57 209 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -57 209 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -57 209 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -48 209 -45 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -48 209 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -47 209 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -47 209 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -56 205 -17 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 8 run setblock -56 205 -16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -56 205 -15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -56 205 -14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -56 205 -13 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 8 run setblock -55 205 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -54 205 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -53 205 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -52 205 -17 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 8 run setblock -52 205 -13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -51 205 -17 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 8 run setblock -51 205 -16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -51 205 -15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -51 205 -14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -51 205 -13 minecraft:dark_oak_fence[west=true,north=true] keep
return 9
