# 구역 건설 (normal28_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 8 10 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 0 210 6 0 210 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 10 0 207 12 minecraft:calcite
execute if score #zs room matches 2 run fill 0 208 19 0 209 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 9 0 210 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 15 19 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 7 19 206 9 minecraft:andesite
execute if score #zs room matches 2 run fill 19 205 7 19 206 11 minecraft:calcite
execute if score #zs room matches 2 run fill 11 209 0 16 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 0 15 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 0 2 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 7 207 0 10 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill 15 203 0 15 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill 0 206 19 1 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 209 19 17 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 201 19 12 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 14 210 19 17 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 206 19 9 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 2 201 1 3 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 2 3 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 6 4 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 7 5 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 7 18 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 8 4 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 8 16 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 9 3 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 9 15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 10 1 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 11 2 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 15 14 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 16 13 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 17 14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 18 16 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 1 1 201 9 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 1 1 202 9 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 2 2 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 2 2 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 3 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 6 3 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 7 4 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 7 4 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 8 18 201 9 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 8 18 202 9 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 9 16 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 9 16 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 15 15 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 15 15 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 14 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill 14 202 16 14 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 16 16 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 16 16 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 17 18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 17 18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 18 202 16 minecraft:dirt
execute if score #zs room matches 2 run fill 17 203 10 18 203 16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 15 16 202 15 minecraft:dirt
execute if score #zs room matches 2 run fill 16 203 15 16 203 15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 12 2 205 15 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 1 206 12 2 206 15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 12 4 206 13 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 3 207 12 4 207 13 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 3 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned 15 201 5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 13 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 12 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 13 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 16 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 12 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 2 203 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 17 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 1 207 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 1 207 14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 1 207 15 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 2 207 13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 4 208 12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 208 13 minecraft:cherry_leaves[persistent=true] keep
return 3
