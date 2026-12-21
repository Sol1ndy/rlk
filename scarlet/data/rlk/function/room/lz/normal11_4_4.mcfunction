# 구역 건설 (normal11_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -3 200 -50 -2 200 -49 minecraft:moss_block
execute if score #zs room matches 5 run fill -42 200 -45 -40 200 -44 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 200 -59 -53 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 -53 -36 200 -52 minecraft:moss_block
execute if score #zs room matches 5 run fill -55 200 -50 -54 200 -48 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 200 -57 -30 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -5 200 -47 -2 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -44 -60 210 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -60 201 -52 -60 210 -52 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 201 -60 -60 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 208 -56 -60 209 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -60 204 -46 -60 206 -43 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 -53 -60 210 -49 minecraft:cobblestone
execute if score #zs room matches 5 run fill -49 206 -60 -44 207 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -45 201 -60 -44 202 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -57 203 -60 -56 205 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -46 201 -41 -46 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -51 210 -41 -47 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 209 -41 -49 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 210 -41 -50 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 208 -41 -51 209 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 208 -60 -27 208 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 201 -60 -37 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -34 209 -60 -33 209 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -36 210 -60 -36 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -60 -40 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 210 -60 -36 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 209 -41 -35 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 204 -41 -21 205 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -30 201 -41 -25 204 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 207 -41 -38 210 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -30 204 -41 -26 206 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -1 204 -53 -1 207 -52 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 -47 -1 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 -56 -1 205 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -18 205 -60 -15 208 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -16 203 -60 -11 203 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -3 203 -60 -2 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -7 206 -60 -7 208 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 208 -60 -16 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -20 203 -40 -20 204 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -20 204 -38 -20 205 -37 minecraft:andesite
execute if score #zs room matches 5 run fill -20 207 -34 -20 210 -30 minecraft:andesite
execute if score #zs room matches 5 run fill -20 209 -32 -20 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -26 -20 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 204 -32 -20 206 -32 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 -27 -1 210 -27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 206 -36 -1 206 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 -27 -1 210 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 -26 -1 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -37 -1 204 -32 minecraft:andesite
execute if score #zs room matches 5 run fill -13 210 -21 -13 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 209 -21 -2 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -13 210 -21 -8 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -47 201 -59 -47 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -59 -41 201 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -58 -41 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -58 -13 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -57 -15 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -56 -40 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -56 -17 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -55 -18 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -54 -15 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -53 -42 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -53 -19 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -52 -48 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -52 -43 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -52 -16 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -52 -7 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -51 -44 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -51 -24 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -51 -17 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -50 -23 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -47 -35 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -46 -37 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -46 -35 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -45 -38 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -45 -30 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -45 -26 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -44 -30 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -43 -29 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -43 -26 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -42 -12 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -40 -16 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -39 -2 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -38 -5 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -37 -7 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -36 -6 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -33 -8 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -31 -6 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -29 -4 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -28 -2 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -27 -4 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -59 -46 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -46 202 -59 -46 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -59 -43 201 -59 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -59 -43 202 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -58 -42 201 -54 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -58 -42 202 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -53 -43 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -53 -43 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -52 -47 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -52 -47 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -52 -44 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -52 -44 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -46 -36 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -46 -36 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -45 -37 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -45 -37 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -45 -35 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -45 -35 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -44 -31 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -44 -31 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -43 -30 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -43 -30 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -42 -31 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -42 -31 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -36 -5 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 -36 -5 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -34 -6 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 -34 -6 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -34 -2 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -34 -2 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -29 -2 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 -29 -2 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -59 -45 202 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -45 203 -59 -45 203 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -58 -44 202 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -44 203 -58 -44 203 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -44 -35 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -36 203 -44 -35 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -43 -32 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -34 203 -43 -32 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -59 -29 205 -58 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -31 206 -59 -29 206 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -29 -10 205 -28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -11 206 -29 -10 206 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -56 -2 206 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -2 207 -56 -2 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -54 -16 206 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -17 207 -54 -16 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -53 -18 206 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -18 207 -53 -18 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -52 -17 206 -52 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -18 207 -52 -17 207 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -57 -35 207 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -36 208 -57 -35 208 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -55 -59 207 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -59 208 -55 -59 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -55 -36 207 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -36 208 -55 -36 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -56 -37 207 -55 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -37 208 -56 -37 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -54 -44 207 -53 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -45 208 -54 -44 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -37 -2 207 -35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -4 208 -37 -2 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -60 186 -49 -54 199 -44 minecraft:stone
execute if score #zs room matches 7 run fill -52 186 -49 -48 199 -44 minecraft:stone
execute if score #zs room matches 7 run fill -46 186 -49 -40 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill -21 186 -49 -14 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill -12 186 -49 -1 199 -44 minecraft:stone
execute if score #zs room matches 9 run fill -59 186 -48 -55 186 -45 minecraft:dirt
execute if score #zs room matches 9 run fill -59 187 -48 -55 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -59 189 -48 -55 201 -45 minecraft:air
execute if score #zs room matches 9 run fill -51 186 -48 -49 186 -45 minecraft:dirt
execute if score #zs room matches 9 run fill -51 187 -48 -49 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -51 189 -48 -49 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -45 186 -48 -41 186 -45 minecraft:dirt
execute if score #zs room matches 10 run fill -45 187 -48 -41 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -45 189 -48 -41 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -20 186 -48 -15 186 -45 minecraft:dirt
execute if score #zs room matches 10 run fill -20 187 -48 -15 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -20 189 -48 -15 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -11 186 -48 -2 186 -45 minecraft:dirt
execute if score #zs room matches 10 run fill -11 187 -48 -2 188 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -11 189 -48 -2 201 -45 minecraft:air
execute if score #zs room matches 11 positioned -51 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 11 positioned -6 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 11 positioned -22 201 -51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -6 201 -42 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned -16 201 -29 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned -38 201 -48 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -19 201 -49 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 11 positioned -50 202 -52 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned -57 201 -49 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -23 202 -45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -15 201 -34 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -41 201 -44 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -24 201 -57 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned -36 201 -51 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned -25 202 -50 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 11 positioned -19 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -7 202 -31 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned -15 201 -38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -47 201 -44 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 11 positioned -19 201 -25 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 11 positioned -28 202 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -48 201 -49 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -21 201 -57 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 11 positioned -12 201 -38 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned -52 201 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -29 201 -55 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -58 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -24 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -8 201 -53 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -59 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -9 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -9 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -17 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -18 202 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -26 202 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -4 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -3 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -40 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -7 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -23 202 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -14 201 -22 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -19 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -10 201 -26 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -9 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -10 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -39 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -16 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -48 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -12 201 -58 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -26 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -5 202 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -53 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -49 201 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -9 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -9 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -30 201 -56 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 run setblock -59 209 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -45 209 -54 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -44 209 -54 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -37 209 -56 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -37 209 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -36 209 -57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -36 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -36 209 -55 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -31 207 -58 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -30 207 -59 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -29 207 -59 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -29 207 -58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -18 208 -53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -17 208 -52 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -16 208 -54 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -16 208 -53 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -11 207 -28 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -10 207 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -4 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -4 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -3 209 -36 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -3 209 -35 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -2 208 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -2 208 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -2 208 -54 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -2 209 -35 minecraft:cherry_leaves[persistent=true] keep
return 12
