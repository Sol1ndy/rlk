# 구역 건설 (levelup4_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 43 200 26 46 200 27 minecraft:gravel
execute if score #zs room matches 2 run fill 47 200 31 50 200 34 minecraft:packed_mud
execute if score #zs room matches 2 run fill 54 200 33 55 200 35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 209 37 40 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 34 40 210 34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 40 209 20 40 210 23 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 24 59 210 24 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 209 36 59 210 37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 207 30 59 210 32 minecraft:calcite
execute if score #zs room matches 2 run fill 43 209 20 43 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 208 20 58 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill 42 205 20 46 208 20 minecraft:calcite
execute if score #zs room matches 2 run fill 43 210 20 46 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 52 210 20 56 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 205 39 47 206 39 minecraft:tuff
execute if score #zs room matches 2 run fill 57 210 39 57 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:podzol
execute if score #zs room matches 2 positioned 53 201 36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 56 202 26 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 56 201 34 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 49 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 58 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 48 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 41 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 55 202 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 41 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 45 201 26 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 49 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 51 208 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 52 208 24 minecraft:cherry_leaves[persistent=true] keep
return 3
