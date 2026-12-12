# 구역 건설 (levelup6_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 -40 -16 200 -39 minecraft:gravel
execute if score #zs room matches 4 run fill -2 200 -50 -1 200 -47 minecraft:packed_mud
execute if score #zs room matches 4 run fill 4 200 -50 7 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -1 200 -45 0 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -9 200 -40 -8 200 -39 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 200 -49 9 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -3 200 -24 -2 200 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 200 -58 3 200 -55 minecraft:packed_mud
execute if score #zs room matches 4 run fill -14 200 -54 -11 200 -52 minecraft:gravel
execute if score #zs room matches 4 run fill -11 200 -42 -7 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 210 -49 -20 210 -47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -50 -20 210 -48 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 -55 -20 207 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 202 -41 -20 204 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -15 204 -60 -12 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -9 201 -60 -4 202 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -13 208 -60 -11 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -16 209 -60 -16 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -2 210 -60 -2 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -23 -20 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 204 -30 -20 205 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -32 -20 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -36 -20 210 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 -30 -20 203 -29 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 -30 -1 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 -31 -1 202 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 206 -36 -1 209 -36 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -24 -1 210 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 201 -21 -17 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -13 210 -21 -12 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 205 -21 -14 208 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -19 206 -21 -16 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 210 -21 -4 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -48 19 203 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 205 -53 19 205 -50 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 -51 19 210 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 208 -60 13 209 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 11 210 -60 15 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 207 -60 11 208 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 201 -41 5 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 16 209 -41 17 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 209 -41 6 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -41 4 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 18 203 -41 18 204 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 12 209 -41 14 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -9 201 -59 -3 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -59 8 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -58 -8 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -58 -3 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -57 -2 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -55 -6 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -54 -3 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -53 -15 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -52 -17 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -52 -15 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -52 -5 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -45 -11 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -44 -11 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -43 -12 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -42 -18 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -37 -6 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -36 -10 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -36 -7 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -31 -8 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -27 -8 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -26 -10 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -26 -7 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -24 -6 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -58 -5 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -58 -5 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -57 -8 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -57 -8 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -57 -4 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -57 -4 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -55 -5 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -55 -5 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -52 -16 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -52 -16 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -51 -17 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -51 -17 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -50 -18 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -50 -18 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -49 -19 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -49 -19 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -45 -19 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -45 -19 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -45 -15 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -45 -15 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -44 -16 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -44 -16 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -44 -12 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -44 -12 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -43 -18 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -43 -18 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -36 -8 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -36 -8 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -26 -9 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -26 -9 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -25 -8 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -25 -8 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -24 -7 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -24 -7 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -50 -17 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -50 -17 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -49 -18 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -49 -18 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -48 -19 202 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -48 -19 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -45 -16 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -16 203 -45 -16 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 1 186 -60 6 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 1 186 -51 6 199 -41 minecraft:stone
execute if score #zs room matches 4 run fill -16 186 -41 -12 199 -35 minecraft:stone
execute if score #zs room matches 5 run fill -16 186 -33 -12 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -30 -15 199 -21 minecraft:stone
execute if score #zs room matches 7 run fill 2 186 -59 5 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 2 187 -59 5 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 2 189 -59 5 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 2 186 -50 5 186 -42 minecraft:dirt
execute if score #zs room matches 9 run fill 2 187 -50 5 188 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 2 189 -50 5 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -15 186 -40 -13 186 -36 minecraft:dirt
execute if score #zs room matches 9 run fill -15 187 -40 -13 188 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 -40 -13 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -15 186 -32 -13 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill -15 187 -32 -13 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 -32 -13 201 -22 minecraft:air
execute if score #zs room matches 10 run fill -19 186 -29 -16 186 -22 minecraft:dirt
execute if score #zs room matches 10 run fill -19 187 -29 -16 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -19 189 -29 -16 201 -22 minecraft:air
execute if score #zs room matches 10 positioned -19 201 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 9 201 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 1 201 -54 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -3 201 -51 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -12 201 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -17 203 -51 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -6 201 -38 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned 5 201 -51 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 8 201 -51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -11 201 -55 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -3 201 -45 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -16 201 -41 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -8 203 -25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -16 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -8 201 -29 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -17 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 2 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -16 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 14 201 -50 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 2 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -13 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -12 202 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -13 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -14 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 17 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -9 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -2 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -14 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -8 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -4 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 203 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 16 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -19 204 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 203 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -1 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -11 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -17 202 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -5 201 -44 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned -7 201 -42 run function rlk:room/prop/i_sakura
return 11
