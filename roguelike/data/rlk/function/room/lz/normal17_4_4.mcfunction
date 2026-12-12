# 구역 건설 (normal17_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -55 200 -4 -53 200 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 200 -6 -42 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -55 200 7 -54 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 200 7 -57 200 9 minecraft:packed_mud
execute if score #zs room matches 4 run fill -26 200 1 -22 200 2 minecraft:packed_mud
execute if score #zs room matches 4 run fill -52 200 -6 -50 200 -5 minecraft:packed_mud
execute if score #zs room matches 4 run fill -58 200 -1 -54 200 0 minecraft:packed_mud
execute if score #zs room matches 4 run fill -60 204 -8 -60 205 -3 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 -17 -60 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -8 -60 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 204 -8 -41 207 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -41 203 -11 -41 204 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -41 208 -4 -41 208 -3 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 210 -12 -41 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 203 -11 -41 206 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 209 -9 -41 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 209 -20 -50 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 205 -20 -50 208 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -55 203 -20 -55 206 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -47 206 -20 -43 209 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -60 208 17 -60 210 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 11 -60 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 208 4 -60 210 6 minecraft:calcite
execute if score #zs room matches 4 run fill -46 203 19 -42 205 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -52 209 19 -48 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 204 19 -46 204 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 209 0 -21 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 206 14 -21 208 19 minecraft:andesite
execute if score #zs room matches 4 run fill -27 201 0 -27 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -24 210 0 -21 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 201 0 -33 201 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 202 19 -25 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill -30 201 19 -27 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -25 210 19 -24 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -29 209 19 -26 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -16 -42 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -14 -45 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -14 -42 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -13 -49 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -10 -48 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -9 -42 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -24 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 11 -33 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 11 -25 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 12 -32 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 12 -26 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 13 -45 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 13 -27 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 14 -42 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 15 -46 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 15 -41 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 16 -49 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 16 -41 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 18 -40 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -14 -43 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 -14 -43 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -13 -45 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -13 -45 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -13 -42 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 -13 -42 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -11 -47 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -11 -47 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -10 -47 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -10 -47 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 11 -26 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 11 -26 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 12 -27 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 12 -27 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 15 -43 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -45 202 15 -43 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 16 -46 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 16 -46 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 16 -42 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 16 -42 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 17 -48 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 17 -48 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 17 -42 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 17 -42 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 18 -41 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 18 -41 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 16 -44 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -45 203 16 -44 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 17 -46 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -47 203 17 -46 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 17 -43 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -43 203 17 -43 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -11 -45 207 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -46 208 -11 -45 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -10 -45 207 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -45 208 -10 -45 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -10 -46 207 -10 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -46 208 -10 -46 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 18 -49 207 18 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -51 208 18 -49 208 18 minecraft:podzol
execute if score #zs room matches 5 run fill -50 186 -7 -41 199 0 minecraft:stone
execute if score #zs room matches 6 run fill -41 186 2 -35 199 8 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 2 -27 199 8 minecraft:stone
execute if score #zs room matches 7 run fill -25 186 2 -21 199 8 minecraft:stone
execute if score #zs room matches 7 run fill -28 186 4 -24 199 8 minecraft:stone
execute if score #zs room matches 7 run fill -49 186 -6 -42 186 -1 minecraft:dirt
execute if score #zs room matches 7 run fill -49 187 -6 -42 188 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -49 189 -6 -42 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -40 186 3 -36 186 7 minecraft:dirt
execute if score #zs room matches 8 run fill -40 187 3 -36 188 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -40 189 3 -36 201 7 minecraft:air
execute if score #zs room matches 8 run fill -32 186 3 -28 186 7 minecraft:dirt
execute if score #zs room matches 8 run fill -32 187 3 -28 188 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -32 189 3 -28 201 7 minecraft:air
execute if score #zs room matches 9 run fill -24 186 3 -22 186 7 minecraft:dirt
execute if score #zs room matches 9 run fill -24 187 3 -22 188 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -24 189 3 -22 201 7 minecraft:air
execute if score #zs room matches 9 run fill -27 186 5 -25 186 7 minecraft:dirt
execute if score #zs room matches 9 run fill -27 187 5 -25 188 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 5 -25 201 7 minecraft:air
execute if score #zs room matches 9 positioned -55 201 -6 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 9 positioned -31 203 11 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -36 201 8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -52 201 3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -53 201 -8 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -36 201 13 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -48 202 -14 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -50 201 -8 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -55 201 18 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -43 203 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -33 201 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -53 201 15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -59 201 13 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -41 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -46 203 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -42 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -31 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -46 201 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -48 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -30 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -56 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -36 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -25 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -42 201 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -25 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -36 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -53 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -50 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -58 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -51 201 -1 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -35 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -24 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -44 202 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -47 201 -8 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -41 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -49 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -38 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -33 202 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -56 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -55 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 run setblock -51 209 18 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -50 209 18 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -49 209 18 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -46 209 -11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -45 209 -11 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -45 201 6 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned -49 201 3 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -51 201 5 run function rlk:room/prop/i_sakura
return 10
