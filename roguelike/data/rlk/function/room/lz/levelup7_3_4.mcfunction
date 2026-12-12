# 구역 건설 (levelup7_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 33 200 30 36 200 33 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 200 32 32 200 34 minecraft:gravel
execute if score #zs room matches 2 run fill 27 200 26 28 200 27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 32 20 204 33 minecraft:tuff
execute if score #zs room matches 2 run fill 20 204 32 20 207 36 minecraft:calcite
execute if score #zs room matches 2 run fill 20 209 39 20 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 22 20 205 23 minecraft:calcite
execute if score #zs room matches 2 run fill 20 209 25 20 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 27 39 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 209 22 39 210 23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 36 39 210 36 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 201 25 39 201 30 minecraft:andesite
execute if score #zs room matches 2 run fill 25 201 20 25 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 25 205 20 25 206 20 minecraft:andesite
execute if score #zs room matches 2 run fill 20 201 20 20 201 20 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 20 29 201 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 22 201 20 24 201 20 minecraft:andesite
execute if score #zs room matches 2 run fill 31 210 20 32 210 20 minecraft:calcite
execute if score #zs room matches 2 run fill 27 210 39 27 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 209 39 29 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 201 39 28 201 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 34 201 21 34 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 22 35 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 24 37 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 25 38 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 21 38 201 21 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 21 38 202 21 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 24 38 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 24 38 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 21 30 206 23 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 28 207 21 30 207 23 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 23 34 207 24 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 33 208 23 34 208 24 minecraft:podzol
execute if score #zs room matches 2 positioned 21 201 21 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 36 201 29 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 36 201 32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 36 201 26 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 35 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 23 201 33 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 22 201 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 30 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 28 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 31 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 31 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 37 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 28 208 21 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 28 208 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 208 21 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 30 208 22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 33 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 33 209 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 34 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 34 209 24 minecraft:short_grass keep
return 3
