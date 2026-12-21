# 구역 건설 (normal27_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 2 200 -52 6 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 28 200 -56 31 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 14 200 -47 17 200 -46 minecraft:packed_mud
execute if score #zs room matches 3 run fill 17 200 -56 18 200 -53 minecraft:moss_block
execute if score #zs room matches 3 run fill 35 200 -57 36 200 -55 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 36 200 -59 37 200 -57 minecraft:gravel
execute if score #zs room matches 3 run fill 8 200 -48 9 200 -46 minecraft:gravel
execute if score #zs room matches 3 run fill 29 200 -58 30 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 201 -44 0 202 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 206 -48 0 209 -43 minecraft:andesite
execute if score #zs room matches 3 run fill 0 206 -59 0 209 -58 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 203 -46 0 205 -43 minecraft:tuff
execute if score #zs room matches 3 run fill 0 204 -47 0 206 -47 minecraft:andesite
execute if score #zs room matches 3 run fill 0 209 -59 0 210 -59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -60 3 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 209 -60 9 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 7 209 -60 10 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 11 209 -60 13 210 -60 minecraft:calcite
execute if score #zs room matches 3 run fill 2 206 -60 2 206 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 14 206 -60 14 209 -60 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -41 12 204 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 4 201 -41 4 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 1 205 -41 4 205 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 13 210 -41 15 210 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 5 210 -41 8 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 201 -52 39 210 -52 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 39 206 -59 39 207 -59 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 201 -51 39 210 -51 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 39 210 -56 39 210 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 210 -44 39 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 26 201 -60 26 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 20 201 -60 20 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 37 208 -60 39 209 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 36 210 -41 36 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 26 203 -41 28 205 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 33 202 -41 38 205 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 37 201 -41 38 203 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 25 201 -41 25 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 30 209 -41 34 210 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -45 37 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -44 32 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -44 32 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -44 38 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 38 203 -44 38 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -59 20 205 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 206 -59 20 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -59 21 205 -59 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 21 206 -59 21 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -48 30 206 -47 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 29 207 -48 30 207 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -42 27 206 -42 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 25 207 -42 27 207 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 0 186 -60 8 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 positioned 30 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 6 positioned 31 203 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 38 201 -51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 6 201 -48 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 22 201 -56 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 34 201 -51 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 31 201 -52 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 11 201 -55 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 6 positioned 34 201 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 36 201 -54 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 22 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 33 204 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 7 201 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 28 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 15 201 -49 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 202 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 15 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 33 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 17 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 19 202 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 14 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 20 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 26 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock 19 207 -59 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 20 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 25 208 -42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 208 -42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 208 -48 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 208 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -47 minecraft:short_grass keep
return 7
