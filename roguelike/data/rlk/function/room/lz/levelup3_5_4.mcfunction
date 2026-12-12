# 구역 건설 (levelup3_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -44 200 9 -43 200 11 minecraft:packed_mud
execute if score #zs room matches 3 run fill -46 200 19 -42 200 21 minecraft:gravel
execute if score #zs room matches 3 run fill -58 200 17 -57 200 19 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -50 200 12 -49 200 15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 204 10 -60 207 14 minecraft:tuff
execute if score #zs room matches 3 run fill -60 202 0 -60 202 4 minecraft:andesite
execute if score #zs room matches 3 run fill -60 210 12 -60 210 17 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 8 -60 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 9 -41 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 203 16 -41 205 17 minecraft:andesite
execute if score #zs room matches 3 run fill -41 201 5 -41 203 5 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 210 5 -41 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 16 -41 210 16 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -41 205 1 -41 208 3 minecraft:andesite
execute if score #zs room matches 3 run fill -47 201 0 -47 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -42 202 0 -42 203 0 minecraft:andesite
execute if score #zs room matches 3 run fill -54 203 0 -50 205 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 202 23 -60 204 26 minecraft:andesite
execute if score #zs room matches 3 run fill -60 204 26 -60 207 31 minecraft:tuff
execute if score #zs room matches 3 run fill -60 204 20 -60 204 25 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 21 -60 201 22 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 206 34 -60 207 35 minecraft:andesite
execute if score #zs room matches 3 run fill -41 208 25 -41 209 30 minecraft:tuff
execute if score #zs room matches 3 run fill -41 209 27 -41 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 33 -41 203 35 minecraft:moss_block
execute if score #zs room matches 3 run fill -50 201 39 -50 201 39 minecraft:andesite
execute if score #zs room matches 3 run fill -52 209 39 -49 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -47 201 39 -46 203 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -50 210 39 -49 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 8 -59 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 33 -58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 34 -59 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 34 -49 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 35 -48 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 37 -48 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 35 -51 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 35 -51 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 37 -58 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 37 -58 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 24 -58 207 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 26 -58 207 28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 12 -54 186 14 minecraft:dirt
execute if score #zs room matches 5 run fill -59 187 12 -54 188 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:dirt
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:dirt
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 positioned -55 201 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -46 201 7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -57 201 17 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned -50 203 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -54 203 36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -54 201 25 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -56 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -49 202 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -51 202 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -51 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -44 201 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -58 202 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -47 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -45 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -51 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -53 201 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -50 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -55 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -45 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -56 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -56 202 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -49 202 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -57 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -42 201 27 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 run setblock -59 209 24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 26 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 28 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 26 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -55 201 21 run function rlk:room/prop/i_sakura_big
return 7
