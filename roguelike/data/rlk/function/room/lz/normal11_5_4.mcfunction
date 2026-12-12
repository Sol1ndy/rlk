# 구역 건설 (normal11_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 8 200 -44 10 200 -42 minecraft:gravel
execute if score #zs room matches 4 run fill 10 200 -33 13 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 -52 5 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 207 -51 0 210 -46 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 -48 0 208 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -52 0 202 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -57 0 210 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -59 0 202 -58 minecraft:andesite
execute if score #zs room matches 4 run fill 0 205 -49 0 208 -48 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 -46 19 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -56 19 205 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -47 19 210 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -55 19 210 -55 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 15 201 -60 15 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 17 206 -60 19 207 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 1 210 -60 1 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 11 209 -60 16 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 209 -60 7 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 209 -60 13 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -34 0 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 -31 0 210 -31 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 -28 0 209 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 -26 0 203 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -29 19 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 -9 0 204 -6 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -14 0 202 -10 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -16 0 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -15 0 210 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 202 -5 19 203 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 19 209 -7 19 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -11 19 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -16 19 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -9 19 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 -14 19 206 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 7 207 -1 11 208 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 15 201 -1 15 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 13 210 -1 15 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 210 -1 11 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 14 209 -1 19 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 12 201 -1 17 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 17 201 -59 18 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -31 3 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 5 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -28 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -25 8 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -24 9 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -20 4 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -20 8 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -19 7 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -9 9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -8 7 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -8 13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -7 6 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -7 11 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -7 14 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -29 3 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -29 3 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -28 4 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -26 2 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -26 2 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -25 5 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -25 5 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -24 4 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -24 4 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -24 7 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -24 7 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -23 8 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -23 8 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -10 17 205 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 16 206 -10 17 206 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -10 18 205 -5 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 18 206 -10 18 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -8 17 205 -5 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 16 206 -8 17 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -9 11 206 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 10 207 -9 11 207 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -8 11 206 -8 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 10 207 -8 11 207 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -26 4 207 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 3 208 -26 4 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 2 186 -60 6 199 -52 minecraft:stone
execute if score #zs room matches 5 run fill 11 186 -60 15 199 -55 minecraft:stone
execute if score #zs room matches 5 run fill 11 186 -53 15 199 -49 minecraft:stone
execute if score #zs room matches 6 run fill 2 186 -50 6 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -47 15 199 -40 minecraft:stone
execute if score #zs room matches 7 run fill 3 186 -59 5 186 -53 minecraft:dirt
execute if score #zs room matches 7 run fill 3 187 -59 5 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 3 189 -59 5 201 -53 minecraft:air
execute if score #zs room matches 7 run fill 12 186 -59 14 186 -56 minecraft:dirt
execute if score #zs room matches 7 run fill 12 187 -59 14 188 -56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 12 189 -59 14 201 -56 minecraft:air
execute if score #zs room matches 7 run fill 12 186 -52 14 186 -50 minecraft:dirt
execute if score #zs room matches 7 run fill 12 187 -52 14 188 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 12 189 -52 14 201 -50 minecraft:air
execute if score #zs room matches 7 run fill 3 186 -49 5 186 -41 minecraft:dirt
execute if score #zs room matches 7 run fill 3 187 -49 5 188 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 3 189 -49 5 201 -41 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -46 14 186 -41 minecraft:dirt
execute if score #zs room matches 8 run fill 12 187 -46 14 188 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 -46 14 201 -41 minecraft:air
execute if score #zs room matches 8 positioned 15 201 -15 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 8 positioned 9 202 -5 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 8 positioned 12 201 -20 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned 10 201 -53 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 8 positioned 4 201 -36 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned 9 201 -18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 13 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 8 202 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 6 201 -12 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned 12 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 11 201 -42 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 8 positioned 9 202 -21 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned 10 201 -13 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned 15 201 -43 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 6 202 -6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 18 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 4 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 10 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 11 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 3 201 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 11 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 17 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 6 203 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 5 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 6 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 14 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 12 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 9 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 12 201 -22 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 3 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 9 202 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 4 203 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 15 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 5 201 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 8 201 -46 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 12 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 13 201 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 8 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 13 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 14 201 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 8 202 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 run setblock 3 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 4 209 -26 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 4 209 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 208 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 208 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 208 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 208 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 16 207 -10 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 16 207 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 16 207 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 17 207 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 17 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 17 207 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 17 207 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -10 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 18 207 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned 15 201 -24 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 9 positioned 12 202 -5 run function rlk:room/prop/i_sakura
return 9
