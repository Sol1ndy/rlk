# 구역 건설 (normal25_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 32 200 -45 34 200 -44 minecraft:packed_mud
execute if score #zs room matches 3 run fill 20 209 -56 20 210 -52 minecraft:andesite
execute if score #zs room matches 3 run fill 20 207 -56 20 208 -52 minecraft:andesite
execute if score #zs room matches 3 run fill 20 208 -60 20 208 -58 minecraft:tuff
execute if score #zs room matches 3 run fill 20 205 -43 20 207 -43 minecraft:tuff
execute if score #zs room matches 3 run fill 20 206 -59 20 206 -57 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 209 -46 20 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 209 -43 39 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 201 -60 39 202 -57 minecraft:tuff
execute if score #zs room matches 3 run fill 39 204 -56 39 204 -53 minecraft:calcite
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -57 minecraft:tuff
execute if score #zs room matches 3 run fill 27 202 -60 29 205 -60 minecraft:calcite
execute if score #zs room matches 3 run fill 24 209 -60 29 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 26 208 -60 26 208 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 21 201 -60 21 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 22 202 -60 26 203 -60 minecraft:tuff
execute if score #zs room matches 3 run fill 30 208 -60 30 209 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 210 -35 20 210 -34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 201 -31 20 202 -26 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 204 -23 20 206 -23 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -26 39 202 -25 minecraft:calcite
execute if score #zs room matches 3 run fill 39 201 -24 39 210 -24 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 39 204 -33 39 204 -31 minecraft:moss_block
execute if score #zs room matches 3 run fill 29 203 -21 31 205 -21 minecraft:andesite
execute if score #zs room matches 3 run fill 30 210 -21 33 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 34 209 -21 34 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 24 201 -21 24 202 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 28 202 -21 33 203 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 201 -48 25 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -47 26 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -46 27 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -45 26 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -44 25 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -40 24 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -35 31 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -34 26 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -34 31 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -29 28 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -29 30 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -28 29 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 34 201 -27 38 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -26 36 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -23 38 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -47 25 201 -47 minecraft:dirt
execute if score #zs room matches 3 run fill 21 202 -47 25 202 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -46 21 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 21 202 -46 21 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -46 26 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 25 202 -46 26 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -45 25 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 25 202 -45 25 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 24 201 -44 24 201 -41 minecraft:dirt
execute if score #zs room matches 3 run fill 24 202 -44 24 202 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -41 23 201 -41 minecraft:dirt
execute if score #zs room matches 3 run fill 22 202 -41 23 202 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -34 30 201 -33 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 -34 30 202 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -32 28 201 -30 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 -32 28 202 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -30 30 201 -30 minecraft:dirt
execute if score #zs room matches 3 run fill 29 202 -30 30 202 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -29 29 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill 29 202 -29 29 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -26 38 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 37 202 -26 38 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -25 37 201 -24 minecraft:dirt
execute if score #zs room matches 3 run fill 37 202 -25 37 202 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -24 38 201 -24 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -24 38 202 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -46 24 202 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 22 203 -46 24 203 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -44 23 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 22 203 -44 23 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -25 38 202 -25 minecraft:dirt
execute if score #zs room matches 3 run fill 38 203 -25 38 203 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -46 29 206 -46 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 29 207 -46 29 207 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -48 31 206 -47 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 30 207 -48 31 207 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -47 29 206 -47 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 29 207 -47 29 207 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 30 206 -46 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 30 207 -46 30 207 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -45 21 207 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 21 208 -45 21 208 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -32 29 207 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 29 208 -32 29 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -44 21 207 -41 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 21 208 -44 21 208 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -32 30 207 -31 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 30 208 -32 30 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 20 186 -58 25 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 27 186 -58 39 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 27 186 -54 32 199 -51 minecraft:stone
execute if score #zs room matches 5 run fill 21 186 -57 24 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 21 187 -57 24 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 189 -57 24 201 -54 minecraft:air
execute if score #zs room matches 5 run fill 28 186 -57 38 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 28 187 -57 38 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 189 -57 38 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 28 186 -53 31 186 -52 minecraft:dirt
execute if score #zs room matches 6 run fill 28 187 -53 31 188 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 189 -53 31 201 -52 minecraft:air
execute if score #zs room matches 6 positioned 35 201 -31 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 6 positioned 35 201 -39 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned 36 202 -27 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 27 201 -55 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 27 201 -50 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 33 201 -45 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 32 201 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 36 201 -45 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 33 201 -51 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 24 203 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 28 202 -28 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 24 201 -33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 33 201 -28 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 37 201 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 27 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 34 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 30 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 23 204 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 23 204 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 28 202 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 35 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 30 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 25 202 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 29 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 35 201 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 29 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 run setblock 21 209 -45 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 21 209 -42 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 -41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -46 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 209 -32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 30 208 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 209 -32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 31 208 -48 minecraft:short_grass keep
return 7
