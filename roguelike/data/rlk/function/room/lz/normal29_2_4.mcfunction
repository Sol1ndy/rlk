# 구역 건설 (normal29_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -39 200 -3 -37 200 -2 minecraft:packed_mud
execute if score #zs room matches 3 run fill -58 200 -3 -56 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -58 200 -12 -57 200 -11 minecraft:gravel
execute if score #zs room matches 3 run fill -55 200 -5 -53 200 -3 minecraft:gravel
execute if score #zs room matches 3 run fill -58 200 -5 -55 200 -2 minecraft:gravel
execute if score #zs room matches 3 run fill -28 200 -5 -26 200 -4 minecraft:packed_mud
execute if score #zs room matches 3 run fill -42 200 -14 -39 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -59 200 -19 -58 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 209 -7 -60 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 205 -11 -60 208 -11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 209 -8 -60 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -13 -60 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -20 -59 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -54 209 -20 -51 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -58 210 -20 -54 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -50 204 -20 -45 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -46 209 -20 -44 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -53 207 -1 -53 207 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -54 206 -1 -53 207 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -48 208 -1 -44 209 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -57 207 -1 -54 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -54 201 -1 -52 204 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -21 202 -18 -21 205 -13 minecraft:calcite
execute if score #zs room matches 3 run fill -21 208 -20 -21 209 -16 minecraft:tuff
execute if score #zs room matches 3 run fill -21 209 -6 -21 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -4 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 205 -9 -21 207 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 207 -11 -21 208 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -30 210 -20 -27 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -24 209 -20 -22 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 209 -20 -31 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -35 207 -1 -32 207 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -37 208 -1 -34 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -38 209 -1 -37 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -32 206 -1 -27 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -29 201 -1 -29 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -24 201 -18 -24 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -17 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -14 -59 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -27 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -10 -31 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 -10 -27 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 -9 -31 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -11 -46 205 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -47 206 -11 -46 206 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -10 -46 205 -10 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -48 206 -10 -46 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -9 -47 205 -9 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -48 206 -9 -47 206 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -10 -29 206 -9 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -30 207 -10 -29 207 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -39 208 -19 -39 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -2 -30 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -30 208 -2 -30 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -19 -40 207 -19 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -42 208 -19 -40 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -2 -31 207 -2 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -33 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -57 186 -20 -52 199 -15 minecraft:stone
execute if score #zs room matches 3 run fill -57 186 -13 -52 199 -9 minecraft:stone
execute if score #zs room matches 3 run fill -57 186 -7 -52 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill -47 186 -5 -40 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -56 186 -19 -53 186 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -56 187 -19 -53 188 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 189 -19 -53 201 -16 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -12 -53 186 -10 minecraft:dirt
execute if score #zs room matches 6 run fill -56 187 -12 -53 188 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -12 -53 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -6 -53 186 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -56 187 -6 -53 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -6 -53 201 -2 minecraft:air
execute if score #zs room matches 6 run fill -46 186 -4 -41 186 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -46 187 -4 -41 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -46 189 -4 -41 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -45 201 -14 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 6 positioned -38 201 -16 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -27 201 -7 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -27 202 -14 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -32 201 -7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -52 201 -12 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -47 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -38 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -40 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -28 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -24 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -48 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -33 201 -8 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -39 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -45 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -34 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -42 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -55 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -57 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -47 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -54 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -50 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -48 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock -48 207 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 207 -11 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 207 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -39 209 -19 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -32 209 -2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -31 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -30 208 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -9 minecraft:short_grass keep
return 7
