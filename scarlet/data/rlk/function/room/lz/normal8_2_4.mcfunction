# 구역 건설 (normal8_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 4 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 -18 12 200 -16 minecraft:gravel
execute if score #zs room matches 4 run fill 15 200 12 17 200 13 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 -10 14 200 -9 minecraft:packed_mud
execute if score #zs room matches 4 run fill 8 200 11 11 200 13 minecraft:packed_mud
execute if score #zs room matches 4 run fill 7 200 -15 8 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 -23 14 200 -21 minecraft:packed_mud
execute if score #zs room matches 4 run fill 0 209 -35 0 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -31 0 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -39 0 210 -37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -35 19 210 -35 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 205 -35 19 207 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 203 -37 19 203 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 15 210 -40 17 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 209 -40 14 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 9 201 -40 9 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 0 207 -10 0 208 -5 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 -8 0 206 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 -12 0 210 -10 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -7 19 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 208 -18 19 210 -13 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 -6 19 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -8 19 203 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 13 0 202 16 minecraft:andesite
execute if score #zs room matches 4 run fill 0 205 10 0 206 14 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 13 0 209 14 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 7 0 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 4 19 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 13 19 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 14 19 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 201 19 13 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 10 201 19 10 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 10 204 19 14 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill 13 210 19 17 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 201 19 1 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 5 run fill 1 201 -39 1 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -39 7 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -37 10 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -36 2 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -36 6 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 11 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -35 4 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -35 11 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -33 3 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -30 10 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -13 18 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -11 15 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -11 18 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -4 9 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -3 18 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -2 17 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -1 9 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 0 12 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 0 16 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 1 10 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 1 17 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 3 17 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 4 16 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 5 10 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 5 15 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 6 11 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 7 11 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -39 6 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -39 6 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -36 5 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -36 5 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -36 9 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -36 9 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -35 5 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -35 5 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -35 10 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -35 10 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -34 10 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -34 10 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -33 4 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -33 4 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -31 9 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -31 9 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -11 17 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -11 17 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -10 18 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -10 18 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -5 15 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 -5 15 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -4 14 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -4 14 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 0 13 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 0 13 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 1 12 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 1 12 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 1 15 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 1 15 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 2 12 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 2 12 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 3 16 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 3 16 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 4 11 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 4 11 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -34 9 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 -34 9 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -33 7 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 -33 7 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -17 9 207 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 9 208 -17 9 208 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 14 207 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 208 18 14 208 18 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -35 7 207 -34 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 6 208 -35 7 208 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -17 8 207 -16 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 8 208 -17 8 208 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 2 11 207 3 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 10 208 2 11 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 3 9 207 4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 9 208 3 9 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 4 10 207 4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 10 208 4 10 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 18 11 207 18 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 10 208 18 11 208 18 minecraft:podzol
execute if score #zs room matches 5 run fill 0 186 -28 6 199 -22 minecraft:stone
execute if score #zs room matches 6 run fill 8 186 -28 12 199 -22 minecraft:stone
execute if score #zs room matches 6 run fill 14 186 -28 19 199 -22 minecraft:stone
execute if score #zs room matches 7 run fill 5 186 -27 9 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 1 186 -27 5 186 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 1 187 -27 5 188 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 1 189 -27 5 201 -23 minecraft:air
execute if score #zs room matches 7 run fill 9 186 -27 11 186 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 9 187 -27 11 188 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 9 189 -27 11 201 -23 minecraft:air
execute if score #zs room matches 7 run fill 15 186 -27 18 186 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 15 187 -27 18 188 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 15 189 -27 18 201 -23 minecraft:air
execute if score #zs room matches 8 run fill 6 186 -26 8 186 -24 minecraft:dirt
execute if score #zs room matches 8 run fill 6 187 -26 8 188 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 6 189 -26 8 201 -24 minecraft:air
execute if score #zs room matches 8 positioned 14 201 -33 run function rlk:room/prop/i_house_b_r3
execute if score #zs room matches 8 positioned 15 201 -16 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 8 positioned 16 201 13 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 14 203 1 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 4 201 -18 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned 16 201 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 7 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 6 201 9 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned 6 201 0 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 12 201 12 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 8 202 -30 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned 14 201 9 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 14 201 6 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 15 201 -30 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned 7 201 15 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 7 201 -20 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 9 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 6 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 2 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 18 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 6 204 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 2 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 15 202 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 6 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 15 202 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 6 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 18 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 2 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 14 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 9 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 7 204 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 1 202 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 1 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 13 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 17 203 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 14 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 8 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 1 201 -21 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 18 202 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 13 202 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 16 203 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 run setblock 6 209 -34 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 7 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 8 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 209 3 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 18 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 209 3 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 209 18 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 12 209 18 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 14 209 18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned 10 201 14 run function rlk:room/prop/i_sakura_big
return 9
