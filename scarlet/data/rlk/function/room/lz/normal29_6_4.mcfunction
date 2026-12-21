# 구역 건설 (normal29_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -40 -42 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -52 200 -42 -49 200 -41 minecraft:packed_mud
execute if score #zs room matches 3 run fill -58 200 -26 -55 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -48 200 -57 -44 200 -55 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 201 -44 -60 210 -44 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -60 209 -58 -60 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -53 -60 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 202 -49 -60 203 -46 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 206 -51 -60 207 -51 minecraft:calcite
execute if score #zs room matches 3 run fill -41 209 -56 -41 210 -52 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 201 -51 -41 202 -50 minecraft:andesite
execute if score #zs room matches 3 run fill -41 201 -57 -41 204 -53 minecraft:calcite
execute if score #zs room matches 3 run fill -41 209 -45 -41 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -48 201 -60 -48 202 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -50 203 -60 -47 203 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -45 203 -60 -43 204 -60 minecraft:andesite
execute if score #zs room matches 3 run fill -53 207 -60 -51 209 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -60 209 -40 -60 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 209 -33 -60 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 206 -30 -60 207 -25 minecraft:calcite
execute if score #zs room matches 3 run fill -60 205 -31 -60 207 -31 minecraft:tuff
execute if score #zs room matches 3 run fill -60 209 -37 -60 210 -32 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 209 -34 -41 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 209 -33 -41 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 208 -29 -41 210 -24 minecraft:andesite
execute if score #zs room matches 3 run fill -42 210 -21 -42 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -57 210 -21 -55 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -50 209 -21 -46 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 3 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -40 -42 210 -22 minecraft:air
execute if score #zs room matches 3 run fill -54 201 -52 -50 201 -52 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -51 -54 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 -51 -48 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -50 -56 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -50 -47 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -49 -57 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -49 -47 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 -48 -58 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -45 -48 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -44 -55 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -44 -42 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -43 -42 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -38 -58 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -36 -56 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -36 -44 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -35 -46 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -35 -43 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -34 -54 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -34 -44 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -33 -53 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -33 -45 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -32 -56 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -32 -54 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -31 -57 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -31 -46 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -30 -58 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -30 -55 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -30 -47 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -51 -52 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -51 -52 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -50 -54 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 -50 -54 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -50 -49 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill -49 202 -50 -49 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -49 -56 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -56 202 -49 -56 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -49 -54 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -49 -54 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -49 -50 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -49 -50 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -49 -48 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -49 -48 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -47 -56 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -57 202 -47 -56 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -46 -49 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -46 -49 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -45 -55 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 -45 -55 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -36 -58 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -36 -58 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -35 -57 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill -57 202 -35 -57 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -34 -45 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -34 -45 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -33 -46 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -33 -46 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -31 -47 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -31 -47 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -30 -54 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -30 -54 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -28 -54 201 -28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -54 202 -28 -54 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -49 -51 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -53 203 -49 -51 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -48 -50 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -50 203 -48 -50 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -47 -54 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -54 203 -47 -54 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -47 -49 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -49 203 -47 -49 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -46 -55 202 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -55 203 -46 -55 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -29 -53 202 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -53 203 -29 -53 203 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -30 -53 202 -30 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -53 203 -30 -53 203 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -28 -53 202 -28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -53 203 -28 -53 203 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -32 -49 203 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -51 204 -32 -49 204 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -33 -48 203 -33 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -52 204 -33 -48 204 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -32 -52 203 -28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -52 204 -32 -52 204 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -32 -48 203 -28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -48 204 -32 -48 204 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -28 -49 203 -28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -51 204 -28 -49 204 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -55 -59 206 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -59 207 -55 -59 207 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -52 -59 206 -52 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -48 -55 207 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -56 208 -48 -55 208 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -47 -55 207 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -55 208 -47 -55 208 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -51 -50 207 -50 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -51 208 -51 -50 208 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -49 -55 207 -49 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -55 208 -49 -55 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -48 -54 207 -48 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -54 208 -48 -54 208 -48 minecraft:podzol
execute if score #zs room matches 4 positioned -49 201 -56 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 4 positioned -48 203 -49 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -47 201 -55 run function rlk:room/prop/i_sakura
execute if score #zs room matches 4 positioned -49 201 -25 run function rlk:room/prop/i_rock
execute if score #zs room matches 4 positioned -45 202 -35 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -53 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -54 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -46 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -50 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -46 202 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -48 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -52 201 -56 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -49 201 -40 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -52 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -44 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -53 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -51 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -49 201 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -59 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -43 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -44 201 -58 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -53 202 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -48 202 -51 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -45 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -47 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 run setblock -59 208 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -56 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -55 209 -48 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -55 209 -47 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -54 209 -48 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -51 209 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -50 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -52 205 -33 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 4 run setblock -52 205 -32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -52 205 -31 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 4 run setblock -51 205 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -51 205 -28 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 4 run setblock -50 205 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -50 205 -28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -49 205 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -49 205 -28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 4 run setblock -48 205 -33 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 4 run setblock -48 205 -32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -48 205 -31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -48 205 -30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -48 205 -29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 4 run setblock -48 205 -28 minecraft:dark_oak_fence[west=true,north=true] keep
return 5
