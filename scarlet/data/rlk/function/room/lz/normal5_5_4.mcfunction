# 구역 건설 (normal5_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 31 200 -37 32 200 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 200 -37 4 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 33 200 -43 34 200 -40 minecraft:packed_mud
execute if score #zs room matches 4 run fill 14 200 -39 15 200 -38 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 -40 35 200 -39 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 -35 34 200 -32 minecraft:packed_mud
execute if score #zs room matches 4 run fill 25 200 -48 28 200 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -31 0 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -39 0 210 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -30 0 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 204 -40 16 204 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 3 207 -40 3 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 9 208 -40 14 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 8 207 -40 13 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 9 210 -40 9 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 209 -40 5 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 208 -21 6 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 18 209 -21 19 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 208 -21 16 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 209 -21 13 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -52 20 202 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -42 20 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -52 20 210 -52 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 201 -46 20 203 -43 minecraft:andesite
execute if score #zs room matches 4 run fill 20 202 -54 20 202 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 20 202 -48 20 204 -46 minecraft:andesite
execute if score #zs room matches 4 run fill 39 205 -59 39 205 -58 minecraft:calcite
execute if score #zs room matches 4 run fill 39 203 -57 39 205 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 210 -57 39 210 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 -47 39 210 -47 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 32 207 -60 35 209 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 22 210 -60 27 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 210 -60 39 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 209 -60 38 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 30 206 -60 34 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 39 209 -37 39 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -32 39 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -25 39 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -36 39 209 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 206 -39 39 209 -39 minecraft:tuff
execute if score #zs room matches 4 run fill 38 209 -21 39 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 38 209 -21 38 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 30 201 -21 30 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 25 206 -21 27 206 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 32 209 -21 32 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 32 201 -54 36 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -53 32 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -53 37 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -52 31 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -52 38 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -51 30 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -51 38 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:podzol
execute if score #zs room matches 5 positioned 16 201 -35 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 5 positioned 33 203 -51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 25 201 -45 run function rlk:room/prop/i_hall
execute if score #zs room matches 5 positioned 3 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 35 203 -53 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 29 201 -35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 6 201 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 33 201 -38 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 9 201 -35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned 10 201 -27 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 5 positioned 12 201 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 8 201 -32 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned 23 201 -57 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 33 201 -41 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 21 201 -45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 18 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 32 203 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 4 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 32 203 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 23 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 23 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 22 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 33 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 32 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 26 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 38 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 34 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 37 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 23 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 34 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 31 202 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 36 203 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 37 202 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 25 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 37 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 34 203 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 24 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 22 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 37 203 -50 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 28 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 run setblock 23 207 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 24 207 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 25 207 -54 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 25 207 -53 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 26 207 -55 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 26 207 -54 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 26 207 -53 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 27 207 -55 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 27 207 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -48 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 209 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -45 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 207 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 207 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 6 201 -36 run function rlk:room/prop/i_sakura_big
return 6
