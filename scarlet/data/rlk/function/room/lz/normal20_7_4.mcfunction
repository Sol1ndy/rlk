# 구역 건설 (normal20_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 3 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -56 200 22 -53 200 25 minecraft:moss_block
execute if score #zs room matches 3 run fill -59 200 24 -58 200 27 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -50 200 25 -47 200 26 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 201 29 -60 210 29 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -60 210 27 -60 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 34 -60 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 209 33 -60 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 20 -60 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -53 205 20 -50 207 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -42 204 20 -41 205 20 minecraft:calcite
execute if score #zs room matches 3 run fill -50 203 20 -50 203 20 minecraft:andesite
execute if score #zs room matches 3 run fill -58 209 20 -57 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -55 209 20 -55 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 206 39 -51 208 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -58 210 39 -56 210 39 minecraft:andesite
execute if score #zs room matches 3 run fill -49 209 39 -49 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 30 -21 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 204 32 -21 206 36 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 30 -21 210 30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -21 205 36 -21 205 38 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 20 -35 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -22 201 20 -22 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -28 209 20 -24 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 201 20 -34 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -24 210 20 -21 210 20 minecraft:tuff
execute if score #zs room matches 3 run fill -25 208 20 -23 208 20 minecraft:andesite
execute if score #zs room matches 3 run fill -29 201 39 -29 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -25 210 39 -22 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 210 39 -27 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -37 201 39 -37 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -40 201 39 -40 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -31 208 39 -30 210 39 minecraft:tuff
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -44 201 21 -44 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 21 -39 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 21 -23 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 22 -39 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 23 -32 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 24 -33 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 25 -40 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 25 -34 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 25 -26 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 26 -45 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 26 -28 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 27 -32 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 27 -29 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 31 -30 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 21 -41 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 21 -41 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 21 -24 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 21 -24 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 22 -40 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill -40 202 22 -40 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 25 -28 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 25 -28 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 26 -29 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 26 -29 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 27 -30 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 27 -30 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 23 -24 201 23 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -24 202 23 -24 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 21 -28 202 21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -30 203 21 -28 203 21 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 24 -31 202 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -31 203 24 -31 203 24 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 21 -31 202 23 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -31 203 21 -31 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 21 -25 202 24 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -27 203 21 -25 203 24 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 22 -28 202 24 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -30 203 22 -28 203 24 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 28 -52 205 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -52 206 28 -52 206 29 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 28 -51 205 29 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -51 206 28 -51 206 29 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 38 -31 205 38 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -36 206 38 -31 206 38 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 34 -30 206 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -30 207 34 -30 207 35 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 34 -31 206 35 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -31 207 34 -31 207 35 minecraft:podzol
execute if score #zs room matches 4 positioned -54 201 32 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 4 positioned -25 201 32 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 4 positioned -31 204 24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -42 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -45 201 35 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -53 201 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -50 201 21 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -42 202 25 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -52 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -23 201 27 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -44 202 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -48 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -28 201 30 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -54 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -34 201 35 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -26 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -35 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -24 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -41 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -48 201 32 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -25 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -55 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -26 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 run setblock -52 207 28 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -52 207 29 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -51 207 28 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -36 207 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -35 207 38 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -33 207 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -31 208 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -31 208 35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -31 207 38 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -31 204 21 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 4 run setblock -31 204 22 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -31 204 23 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 4 run setblock -27 204 24 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 4 run setblock -26 204 24 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -25 204 24 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 5 positioned -25 201 35 run function rlk:room/prop/i_sakura_big
return 5
