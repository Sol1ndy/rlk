# 구역 건설 (normal15_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 5 200 -47 9 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 22 200 -53 24 200 -52 minecraft:gravel
execute if score #zs room matches 3 run fill 6 200 -50 8 200 -49 minecraft:gravel
execute if score #zs room matches 3 run fill 1 200 -49 5 200 -46 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 200 -49 25 200 -47 minecraft:packed_mud
execute if score #zs room matches 3 run fill 0 201 -51 0 203 -49 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 201 -47 0 210 -47 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 15 208 -60 19 210 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 210 -60 10 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 -60 4 201 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 3 207 -60 6 208 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 15 210 -60 16 210 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 209 -41 11 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 209 -41 18 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 209 -41 8 210 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 39 210 -54 39 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 205 -53 39 206 -48 minecraft:andesite
execute if score #zs room matches 3 run fill 39 201 -50 39 203 -47 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 204 -60 39 206 -55 minecraft:tuff
execute if score #zs room matches 3 run fill 35 202 -60 39 203 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 30 209 -60 31 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 23 209 -60 27 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 34 210 -60 34 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 29 206 -60 30 209 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 30 209 -41 30 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 36 203 -41 39 205 -41 minecraft:calcite
execute if score #zs room matches 3 run fill 21 210 -41 21 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 201 -41 26 201 -41 minecraft:andesite
execute if score #zs room matches 3 run fill 25 210 -41 28 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 8 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -59 17 201 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -58 8 201 -58 minecraft:podzol
execute if score #zs room matches 3 run fill 24 201 -58 24 201 -57 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -57 7 201 -57 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -57 25 201 -53 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -56 8 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -55 24 201 -55 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 -54 15 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -50 10 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 -49 14 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -59 16 201 -59 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 -59 16 202 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -58 11 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 -58 11 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 -58 17 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 -58 17 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -57 10 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:podzol
execute if score #zs room matches 4 positioned 6 201 -53 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 4 positioned 38 201 -56 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 4 positioned 19 201 -45 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned 10 203 -53 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 13 203 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 36 201 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 10 202 -50 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 23 201 -45 run function rlk:room/prop/i_sakura
execute if score #zs room matches 4 positioned 35 201 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 3 201 -45 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned 27 201 -56 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 4 201 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 29 201 -53 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 27 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 29 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 9 203 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 8 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 5 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 19 202 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 17 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 36 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 38 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 29 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 8 202 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 29 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 28 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 26 201 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 run setblock 11 207 -46 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 207 -45 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 12 207 -47 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 12 207 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 12 207 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 21 209 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 21 209 -58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 22 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 22 209 -58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 23 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 26 209 -55 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 26 209 -54 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 27 209 -55 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 27 209 -54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 28 209 -49 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 29 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 29 209 -49 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 30 208 -59 minecraft:cherry_leaves[persistent=true] keep
return 5
