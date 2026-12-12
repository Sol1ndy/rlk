# 구역 건설 (normal24_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -42 200 -51 -38 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -36 200 -34 -35 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill -54 200 -53 -51 200 -52 minecraft:packed_mud
execute if score #zs room matches 4 run fill -27 200 -35 -26 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill -29 200 -59 -25 200 -58 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -48 200 -49 -47 200 -46 minecraft:gravel
execute if score #zs room matches 4 run fill -35 200 -34 -32 200 -31 minecraft:packed_mud
execute if score #zs room matches 4 run fill -60 209 -48 -60 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 203 -48 -60 204 -48 minecraft:calcite
execute if score #zs room matches 4 run fill -60 201 -57 -60 201 -57 minecraft:andesite
execute if score #zs room matches 4 run fill -47 210 -60 -45 210 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -46 205 -60 -44 205 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -58 210 -60 -56 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 210 -60 -48 210 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -57 209 -60 -52 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 204 -60 -46 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -47 209 -41 -44 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 201 -41 -44 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -54 210 -41 -53 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -50 -21 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -44 -21 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -55 -21 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -43 -21 210 -43 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -23 209 -60 -23 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 207 -60 -27 207 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -33 201 -60 -28 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -25 -40 210 -25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -40 209 -37 -40 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -39 -40 210 -35 minecraft:calcite
execute if score #zs room matches 4 run fill -40 207 -35 -40 207 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -40 201 -35 -40 210 -35 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -40 201 -23 -40 210 -23 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 209 -38 -21 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 -34 -21 207 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 202 -26 -21 205 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 -23 -21 208 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -21 201 -28 -21 210 -28 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 209 -32 -21 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 210 -21 -24 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 202 -21 -25 204 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 210 -21 -33 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -24 201 -21 -24 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -25 209 -21 -24 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 201 -21 -33 204 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -50 201 -59 -50 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -57 -59 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -47 -35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -46 -37 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -45 -38 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -45 -36 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -44 -28 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -42 -27 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -41 -26 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -40 -25 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -39 -30 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -45 -35 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -45 -35 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -44 -36 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -44 -36 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -44 -30 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -44 -30 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -39 -31 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -39 -31 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -54 -36 205 -53 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -37 206 -54 -36 206 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -57 186 -60 -52 199 -50 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -60 -42 199 -56 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -54 -42 199 -48 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -48 -52 199 -41 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -46 -42 199 -41 minecraft:stone
execute if score #zs room matches 5 run fill -34 186 -36 -29 199 -30 minecraft:stone
execute if score #zs room matches 6 run fill -56 186 -59 -53 186 -51 minecraft:dirt
execute if score #zs room matches 7 run fill -56 187 -59 -53 188 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -59 -43 186 -57 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 -59 -43 188 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -53 -43 186 -49 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 -53 -43 188 -49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 9 run fill -56 186 -47 -53 186 -42 minecraft:dirt
execute if score #zs room matches 9 run fill -56 187 -47 -53 188 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -45 -43 186 -42 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 -45 -43 188 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -33 186 -35 -30 186 -31 minecraft:dirt
execute if score #zs room matches 10 run fill -33 187 -35 -30 188 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 10 positioned -52 201 -45 run function rlk:room/prop/i_shop
execute if score #zs room matches 10 positioned -34 201 -56 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -28 202 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -39 201 -46 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -25 201 -48 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -39 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -28 201 -28 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -57 201 -56 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -25 201 -57 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -33 201 -27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -27 202 -38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -24 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -24 201 -52 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -36 203 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -46 201 -54 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 10 positioned -40 201 -55 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -22 201 -45 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -46 201 -48 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -38 201 -59 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -28 201 -59 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -22 201 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -29 202 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -24 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -54 201 -46 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -58 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -35 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -37 202 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -35 201 -49 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -35 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -31 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -40 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -55 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -26 202 -41 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -50 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 201 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -57 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -39 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -28 202 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -56 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -34 203 -41 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -53 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -33 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -49 201 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -33 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -49 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -52 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -57 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 run setblock -36 207 -54 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 207 -53 minecraft:cherry_leaves[persistent=true] keep
return 11
