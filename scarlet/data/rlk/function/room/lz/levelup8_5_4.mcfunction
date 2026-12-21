# 구역 건설 (levelup8_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -38 200 -57 -36 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 200 -32 -39 200 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 200 -41 -38 200 -39 minecraft:packed_mud
execute if score #zs room matches 5 run fill -60 201 -48 -60 204 -46 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 -59 -60 201 -56 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -57 minecraft:andesite
execute if score #zs room matches 5 run fill -60 201 -49 -60 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -51 207 -60 -51 207 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -52 204 -60 -48 204 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -47 205 -60 -42 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -51 202 -60 -50 202 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -50 210 -60 -49 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 204 -60 -55 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 206 -24 -60 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -25 -60 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -34 -60 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -31 -60 210 -28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -45 205 -21 -41 208 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -56 201 -21 -56 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -48 205 -21 -44 208 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -54 209 -21 -49 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 210 -21 -46 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -59 -21 210 -59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 203 -57 -21 203 -57 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 205 -52 -21 206 -52 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -51 -21 210 -50 minecraft:andesite
execute if score #zs room matches 5 run fill -21 204 -49 -21 204 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -60 -26 201 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -35 201 -60 -35 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 201 -60 -38 202 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -26 204 -60 -22 205 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -34 210 -60 -34 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 -28 -21 208 -23 minecraft:andesite
execute if score #zs room matches 5 run fill -21 204 -28 -21 206 -25 minecraft:andesite
execute if score #zs room matches 5 run fill -21 201 -35 -21 210 -35 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 209 -38 -21 210 -33 minecraft:andesite
execute if score #zs room matches 5 run fill -25 206 -21 -23 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 209 -21 -36 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 209 -21 -32 209 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -41 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -51 201 -59 -51 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -59 -46 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -58 -45 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -56 -46 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -55 -27 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -55 -23 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -54 -47 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -54 -28 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -54 -22 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -53 -48 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -53 -25 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -52 -49 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -46 -55 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -45 -58 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -45 -53 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -45 -48 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -51 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -44 -45 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -43 -52 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -43 -49 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -43 -45 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -41 -31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -40 -35 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -38 -53 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -37 -51 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -32 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -35 -46 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -35 -42 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -34 -49 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -32 -37 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -32 -32 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -31 -55 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -31 -38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -31 -34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -30 -53 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -30 -33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -29 -55 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -29 -52 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -28 -53 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -27 -54 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -27 -51 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -26 -57 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -24 -31 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -23 -32 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -22 -34 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -59 -50 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -59 -50 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -59 -47 201 -59 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -59 -47 202 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -58 -47 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -58 -47 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -57 -46 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 -57 -46 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -55 -50 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -55 -50 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -55 -48 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -55 -48 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -54 -49 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -54 -49 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -43 -46 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -43 -46 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -49 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -42 -49 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -40 -51 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -40 -51 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -32 -33 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -32 -33 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -31 -33 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -31 -33 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -29 -56 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -58 202 -29 -56 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -28 -54 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -28 -54 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -27 -57 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -58 202 -27 -57 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -26 -58 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -58 202 -26 -58 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -25 -59 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -25 -59 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -24 -32 201 -24 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -24 -32 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -59 -49 202 -58 minecraft:dirt
execute if score #zs room matches 6 run fill -49 203 -59 -49 203 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -58 -48 202 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -48 203 -58 -48 203 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -55 -49 202 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -49 203 -55 -49 203 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -46 -51 205 -46 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -51 206 -46 -51 206 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -47 -51 205 -47 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -52 206 -47 -51 206 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -46 -52 205 -46 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -52 206 -46 -52 206 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -33 -52 205 -32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -53 206 -33 -52 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -52 -31 207 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -32 208 -52 -31 208 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -57 -49 207 -56 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -50 208 -57 -49 208 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -55 -25 207 -54 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -26 208 -55 -25 208 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -29 -59 207 -26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -59 208 -29 -59 208 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -60 186 -60 -53 199 -51 minecraft:stone
execute if score #zs room matches 7 run fill -47 186 -33 -42 199 -27 minecraft:stone
execute if score #zs room matches 7 run fill -59 186 -59 -54 186 -52 minecraft:dirt
execute if score #zs room matches 7 run fill -59 187 -59 -54 188 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -59 -54 201 -52 minecraft:air
execute if score #zs room matches 8 run fill -46 186 -32 -43 186 -28 minecraft:dirt
execute if score #zs room matches 8 run fill -46 187 -32 -43 188 -28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -46 189 -32 -43 201 -28 minecraft:air
execute if score #zs room matches 8 positioned -44 201 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned -39 201 -54 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -40 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -49 201 -27 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -50 201 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -49 203 -36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -50 202 -52 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -42 201 -34 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned -33 202 -30 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 8 positioned -38 201 -29 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -42 201 -28 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned -50 203 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -43 201 -56 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 8 positioned -48 201 -50 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 8 positioned -55 202 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -36 201 -48 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 8 positioned -55 201 -34 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned -41 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -56 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -32 202 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -48 201 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -50 203 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -26 202 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -58 202 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -45 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -55 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -33 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -38 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -38 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -50 203 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -38 201 -58 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -56 201 -35 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -55 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -59 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -45 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -31 202 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -31 201 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -33 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -28 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -43 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -39 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -37 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -58 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -43 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -31 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -43 201 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -45 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -32 201 -47 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -51 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -23 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -48 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -49 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -55 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 run setblock -59 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -53 207 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -53 207 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -52 207 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -52 207 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -51 207 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -50 209 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -32 209 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 209 -52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 209 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -26 209 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -26 209 -54 minecraft:cherry_leaves[persistent=true] keep
return 9
