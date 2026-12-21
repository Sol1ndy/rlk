# 구역 건설 (levelup0_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 28 200 8 32 200 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 12 20 204 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 8 20 210 8 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 205 9 20 208 12 minecraft:calcite
execute if score #zs room matches 2 run fill 39 201 8 39 210 8 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 210 9 39 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 3 39 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill 39 207 5 39 209 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 208 3 39 208 8 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 12 39 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 34 206 0 34 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 33 206 0 34 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 209 0 31 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 209 0 26 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill 20 206 0 22 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill 29 201 0 32 203 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 27 210 19 29 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 25 203 19 25 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 23 206 19 27 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 210 19 34 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 21 201 5 22 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 6 22 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 7 24 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 8 25 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 8 38 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 14 24 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 15 23 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 16 34 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 17 34 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 18 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 6 21 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 6 21 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 7 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 7 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 8 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 8 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 9 24 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 9 24 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 13 23 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 13 23 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 8 22 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 21 203 8 22 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 23 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 23 203 9 23 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 13 22 207 16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 21 208 13 22 208 16 minecraft:podzol
execute if score #zs room matches 2 positioned 38 202 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 23 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 34 202 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 35 201 6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned 30 201 16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 37 202 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 22 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 31 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 29 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 26 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 34 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 22 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 21 209 14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 21 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 22 209 14 minecraft:short_grass keep
return 3
