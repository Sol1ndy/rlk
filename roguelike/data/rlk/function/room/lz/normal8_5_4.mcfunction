# 구역 건설 (normal8_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -50 4 200 -48 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 -55 12 200 -53 minecraft:gravel
execute if score #zs room matches 2 run fill 1 200 -47 4 200 -44 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 200 -55 18 200 -53 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 208 -57 0 210 -54 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -51 0 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -54 0 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -56 0 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -46 0 209 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 -50 19 210 -48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -53 19 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 208 -60 17 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 209 -60 12 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 209 -60 17 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 201 -41 13 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 201 -41 0 204 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -41 12 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 14 202 -41 15 204 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -59 5 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -57 6 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -52 18 201 -51 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -50 15 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -47 18 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -50 18 201 -48 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -50 18 202 -48 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -56 9 206 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 8 207 -56 9 207 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -57 9 206 -57 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 8 207 -57 9 207 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 7 186 -45 19 199 -41 minecraft:stone
execute if score #zs room matches 3 run fill 8 186 -44 18 186 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 8 187 -44 18 188 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 189 -44 18 201 -42 minecraft:air
execute if score #zs room matches 3 positioned 12 201 -55 run function rlk:room/prop/i_sakura
execute if score #zs room matches 3 positioned 18 202 -52 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 5 202 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 10 201 -59 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 3 positioned 3 201 -42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 18 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 8 201 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 13 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 10 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 2 202 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 8 201 -49 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 3 202 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 run setblock 8 208 -57 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 8 208 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 9 208 -56 minecraft:cherry_leaves[persistent=true] keep
return 4
