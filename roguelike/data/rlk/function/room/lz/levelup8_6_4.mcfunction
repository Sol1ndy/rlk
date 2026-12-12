# 구역 건설 (levelup8_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -11 200 -35 -8 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -18 200 -38 -15 200 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 -38 16 200 -35 minecraft:packed_mud
execute if score #zs room matches 4 run fill 15 200 -38 17 200 -35 minecraft:packed_mud
execute if score #zs room matches 4 run fill -17 200 -38 -13 200 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 202 -36 -20 203 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -25 -20 207 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -20 207 -27 -20 209 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -26 -20 206 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 -29 -20 210 -28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -40 -17 201 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 201 -40 -13 202 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -6 209 -40 -1 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 206 -40 -10 209 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -3 201 -21 -2 203 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -14 207 -21 -13 208 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -11 210 -21 -7 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 209 -21 -5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 -54 0 207 -50 minecraft:andesite
execute if score #zs room matches 4 run fill 0 204 -57 0 206 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -45 0 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -49 0 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -46 0 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -46 19 201 -42 minecraft:andesite
execute if score #zs room matches 4 run fill 19 203 -60 19 204 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 19 209 -55 19 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 210 -60 11 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 210 -60 5 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 201 -60 11 201 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 5 209 -60 9 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -30 19 202 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -37 19 203 -36 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -36 19 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -21 19 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -36 19 206 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 19 208 -26 19 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 209 -21 4 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 201 -21 9 202 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -21 1 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -21 19 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 208 -21 15 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 17 201 -56 17 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -50 12 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -49 14 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -48 6 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -48 11 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -48 15 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -47 5 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -47 10 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -46 4 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -42 3 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -42 5 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -41 1 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -40 2 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -40 15 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -39 0 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -39 14 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -38 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -35 2 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -35 10 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -34 5 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -33 -7 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -33 4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -32 -14 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -32 -6 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -31 -13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -31 -7 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -31 -5 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -31 4 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -29 0 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -28 1 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -27 0 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -27 2 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -26 3 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -25 -13 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -25 13 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -24 -8 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -24 8 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -24 16 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -23 16 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -22 -8 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -55 16 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -55 16 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -49 11 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -49 11 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -48 10 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -48 10 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -47 9 201 -47 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -47 9 202 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -46 7 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -46 7 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -46 9 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -46 9 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -45 6 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -45 6 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -42 7 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -42 7 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -41 5 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -41 5 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -41 8 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -41 8 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -40 4 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -40 4 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -40 10 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -40 10 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -39 11 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -39 11 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -38 2 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -38 2 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -31 -8 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -31 -8 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -30 -13 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -30 -13 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -30 -7 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -30 -7 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -27 -1 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -27 -1 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -26 -6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -6 202 -26 -6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -26 0 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -26 0 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -25 1 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -25 1 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -24 13 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 -24 13 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -23 14 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -23 14 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -56 16 201 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 16 202 -56 16 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -54 16 201 -54 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 16 202 -54 16 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -55 15 202 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 -55 15 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -46 8 202 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 -46 8 203 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -45 7 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -45 7 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -56 15 202 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 15 203 -56 15 203 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -54 15 202 -54 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 15 203 -54 15 203 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -57 14 203 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 204 -57 14 204 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -56 11 203 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 9 204 -56 11 204 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 14 203 -52 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 204 -54 14 204 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -57 11 203 -57 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 9 204 -57 11 204 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -56 14 203 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 12 204 -56 14 204 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -52 11 203 -52 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 9 204 -52 11 204 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -39 -2 205 -39 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -23 7 206 -22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 3 207 -23 7 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -54 1 207 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 1 208 -54 1 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -48 7 207 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 7 208 -48 7 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -55 1 207 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 1 208 -55 1 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 7 207 -49 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 7 208 -50 7 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 6 207 -49 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 6 208 -49 6 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -49 8 207 -49 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 8 208 -49 8 208 -49 minecraft:podzol
execute if score #zs room matches 5 positioned -5 201 -33 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned 0 203 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 6 203 -41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -11 201 -37 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned 9 202 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 3 202 -32 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 7 204 -44 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 10 203 -48 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 4 201 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -4 203 -27 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 12 201 -43 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 5 positioned 6 202 -35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 14 202 -49 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned -2 203 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 13 205 -53 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 15 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 6 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -16 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 16 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 5 203 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 14 202 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 12 205 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 16 201 -58 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 6 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -8 202 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -11 203 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 16 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 2 202 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -7 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 15 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 4 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 6 203 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 1 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 12 202 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -15 201 -22 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 run setblock -2 207 -39 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 209 -55 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 209 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 4 208 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 4 208 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 5 208 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 5 208 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 6 209 -49 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 6 208 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 7 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 9 205 -57 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 5 run setblock 9 205 -56 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 9 205 -55 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 9 205 -54 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 9 205 -53 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 9 205 -52 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 5 run setblock 10 205 -57 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 10 205 -52 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 11 205 -57 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 11 205 -52 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 12 205 -57 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 12 205 -52 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 13 205 -57 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 13 205 -52 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 14 205 -57 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 5 run setblock 14 205 -53 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 5 run setblock 14 205 -52 minecraft:dark_oak_fence[west=true,north=true] keep
return 6
