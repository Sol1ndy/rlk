# 구역 건설 (levelup3_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -58 200 -25 -55 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -52 200 -52 -49 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -56 200 -31 -55 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 -51 -53 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -53 -60 203 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 204 -58 -60 204 -57 minecraft:calcite
execute if score #zs room matches 4 run fill -60 201 -54 -60 210 -54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 209 -42 -41 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 205 -57 -41 206 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 -48 -41 204 -46 minecraft:andesite
execute if score #zs room matches 4 run fill -41 203 -55 -41 203 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 209 -43 -41 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -54 206 -60 -50 207 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -59 201 -60 -56 203 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -53 209 -60 -48 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 209 -60 -50 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -43 201 -60 -43 201 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -60 203 -40 -60 206 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -40 -60 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -60 209 -29 -60 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -37 -60 210 -34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 -30 -60 207 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 -24 -60 209 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -55 209 -21 -52 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -48 210 -21 -46 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 205 -21 -53 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 -34 -21 206 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 -31 -21 210 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 -26 -21 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 210 -32 -21 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 209 -40 -22 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -39 209 -40 -34 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 201 -40 -34 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -31 209 -40 -27 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -26 210 -40 -23 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -24 209 -40 -24 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -26 208 -21 -26 209 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -32 208 -21 -32 209 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -34 201 -21 -29 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -35 201 -21 -31 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -59 201 -59 -59 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -59 -52 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -56 -58 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -56 -53 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -55 -54 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -54 -55 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -49 -57 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -48 -58 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -48 -54 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -47 -53 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -46 -52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -50 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -43 -49 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -42 -56 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -50 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -42 -48 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -40 -47 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -38 -57 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -37 -58 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -36 -56 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -36 -50 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -35 -51 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -35 -38 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -43 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -34 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -42 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -32 -35 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -28 -43 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -28 -37 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -27 -42 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -27 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -26 -44 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -26 -39 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -59 -54 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -59 -54 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -56 -55 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -56 -55 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -43 -53 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -43 -53 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -42 -54 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -42 -54 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -42 -51 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -42 -51 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -41 -56 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -41 -56 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -41 -50 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -41 -50 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -39 -57 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -39 -57 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -39 -49 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -39 -49 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -33 -39 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -33 -39 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -32 -38 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -32 -38 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -31 -43 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -31 -43 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -37 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -31 -37 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -56 -59 206 -53 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -59 207 -56 -59 207 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 206 -57 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 207 -57 -59 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -52 -59 206 -52 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -37 -49 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -49 208 -37 -49 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -38 -47 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -48 208 -38 -47 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -48 207 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -49 208 -36 -48 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -35 207 -34 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 208 -35 -35 208 -34 minecraft:podzol
execute if score #zs room matches 5 positioned -56 203 -41 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned -51 201 -57 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned -44 202 -25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned -44 201 -35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned -30 201 -36 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned -52 203 -41 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned -27 201 -31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned -42 201 -37 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned -56 201 -31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned -29 201 -32 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned -45 201 -42 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 5 positioned -48 201 -46 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -40 202 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -57 203 -58 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -26 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -57 202 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -59 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -45 202 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -35 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -42 202 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -52 202 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -42 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -52 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -25 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -41 203 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -59 202 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -40 203 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -57 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -47 201 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -57 202 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -46 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -57 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -50 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -50 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -50 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -47 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -44 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -55 203 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 run setblock -59 208 -56 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -59 208 -55 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -49 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -49 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -48 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -47 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -34 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -35 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -35 209 -34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -51 201 -52 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 6 positioned -46 201 -50 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 6 positioned -48 201 -52 run function rlk:room/prop/i_sakura
return 6
