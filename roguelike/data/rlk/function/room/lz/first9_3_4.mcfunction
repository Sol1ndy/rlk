# 구역 건설 (first9_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -34 200 -31 -30 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -23 200 -33 -21 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill -28 200 -21 -24 200 -20 minecraft:gravel
execute if score #zs room matches 4 run fill -24 200 -31 -21 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -29 200 -34 -26 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill -32 200 -28 -28 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -33 -40 203 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -27 -40 210 -27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -40 210 -28 -40 210 -27 minecraft:calcite
execute if score #zs room matches 4 run fill -40 206 -34 -40 208 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 201 -40 -33 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -27 201 -40 -27 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -25 209 -40 -24 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 201 -40 -27 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -32 203 -40 -28 205 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 204 -18 -40 206 -14 minecraft:andesite
execute if score #zs room matches 4 run fill -40 208 -6 -40 210 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -5 -21 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 -11 -21 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 -13 -21 208 -12 minecraft:calcite
execute if score #zs room matches 4 run fill -21 201 -11 -21 201 -7 minecraft:andesite
execute if score #zs room matches 4 run fill -37 209 -1 -32 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 -1 -36 208 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -24 209 -1 -22 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 -27 -1 210 -22 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 202 -28 -1 204 -23 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -29 -1 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -33 -1 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -15 207 -40 -13 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 201 -40 -10 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -15 209 -21 -15 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 201 -21 -12 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -6 209 -21 -3 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -38 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -36 -37 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -35 -38 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -35 -32 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -34 -35 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -26 -18 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -25 -19 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -25 -14 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -24 -20 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -21 -21 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -10 -35 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -9 -39 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -9 -33 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -8 -32 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -7 -34 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -6 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -39 -31 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -39 -31 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -32 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -36 -32 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -25 -15 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -24 -19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -24 -16 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -24 -16 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -17 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -23 -17 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -9 -36 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -9 -36 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -39 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -8 -39 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -8 -34 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -8 -34 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -7 -37 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -7 -37 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -6 -38 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -6 -38 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -7 -38 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -38 203 -7 -38 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -6 -39 202 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 -6 -39 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -10 -30 205 -9 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -31 206 -10 -30 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -38 -8 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -11 208 -38 -8 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -39 -8 207 -39 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 208 -39 -8 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -16 207 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -17 208 -26 -16 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -25 -18 207 -24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -18 208 -25 -18 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -24 -17 207 -24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -17 208 -24 -17 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -4 -39 207 -2 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -39 208 -4 -39 208 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -12 186 -33 -7 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -21 -33 199 -13 minecraft:stone
execute if score #zs room matches 7 run fill -11 186 -32 -8 186 -22 minecraft:dirt
execute if score #zs room matches 7 run fill -11 187 -32 -8 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 7 run fill -39 186 -20 -34 186 -14 minecraft:dirt
execute if score #zs room matches 7 run fill -39 187 -20 -34 188 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 8 positioned -16 201 -35 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 8 positioned -24 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -29 201 -13 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -39 201 -21 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -16 201 -31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -27 201 -37 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned -28 201 -23 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -36 201 -31 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -25 201 -32 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -12 201 -35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -4 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -22 201 -2 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -4 201 -33 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -34 201 -13 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -24 201 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -24 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -16 203 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -8 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -14 202 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -37 203 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -2 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -29 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -27 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -3 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -33 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -38 202 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -38 203 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -13 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -29 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -18 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -36 203 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -28 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -14 202 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -16 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -10 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -13 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -16 203 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -39 201 -34 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -7 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -38 203 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -9 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -33 201 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -26 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 run setblock -39 209 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -39 209 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -30 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -18 209 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -18 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -17 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -17 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -11 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 209 -39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -10 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 209 -38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 positioned -19 201 -32 run function rlk:room/prop/i_sakura_big
return 9
