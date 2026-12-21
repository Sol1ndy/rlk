# 구역 건설 (first8_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 33 200 -47 37 200 -44 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 201 -57 20 202 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -46 20 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 206 -53 20 206 -52 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 -47 20 210 -44 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 -59 39 210 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -41 39 209 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 33 207 -60 34 210 -60 minecraft:calcite
execute if score #zs room matches 2 run fill 32 207 -60 36 208 -60 minecraft:tuff
execute if score #zs room matches 2 run fill 34 206 -60 39 208 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 209 -60 26 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 201 -60 34 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 25 208 -41 26 210 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 23 201 -41 28 204 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 26 210 -41 30 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 206 -41 29 208 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -59 27 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -56 27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -55 34 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -55 38 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -54 37 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -59 28 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -59 28 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -59 38 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 -59 38 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -56 34 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -56 34 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -55 37 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -55 37 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -59 36 202 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 35 203 -59 36 203 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -59 32 207 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 30 208 -59 32 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -59 29 207 -57 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 29 208 -59 29 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -59 34 207 -57 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 33 208 -59 34 208 -57 minecraft:podzol
execute if score #zs room matches 2 positioned 33 201 -45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 36 201 -45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 21 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 35 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 35 201 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 30 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 35 201 -51 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 29 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 33 203 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 29 209 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 -58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 -57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 32 209 -58 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 33 209 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 33 209 -57 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 34 209 -57 minecraft:cherry_leaves[persistent=true] keep
return 3
