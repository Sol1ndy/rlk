# 구역 건설 (normal18_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 9 11 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 12 200 2 14 200 5 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 207 13 0 209 18 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 12 0 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 203 17 0 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 5 0 208 8 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 11 19 205 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 14 19 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 16 19 210 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 6 19 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 201 0 12 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 9 202 0 12 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill 9 201 0 13 203 0 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 0 3 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 9 202 19 10 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill 1 208 19 5 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 15 204 19 17 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 203 19 4 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 208 19 11 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 15 201 5 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 7 18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 14 17 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 3 8 205 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 7 206 3 8 206 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 17 12 206 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 12 207 17 12 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 17 11 206 18 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 10 207 17 11 207 18 minecraft:podzol
execute if score #zs room matches 2 positioned 18 202 6 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 2 positioned 17 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 7 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 1 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 7 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 16 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 8 207 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 11 208 18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 12 208 17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 12 208 18 minecraft:short_grass keep
return 3
