# 구역 건설 (levelup10_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 25 47 200 26 minecraft:packed_mud
execute if score #zs room matches 2 run fill 48 200 24 51 200 25 minecraft:packed_mud
execute if score #zs room matches 2 run fill 41 200 28 42 200 31 minecraft:gravel
execute if score #zs room matches 2 run fill 40 210 23 40 210 26 minecraft:andesite
execute if score #zs room matches 2 run fill 40 209 30 40 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 204 28 40 206 29 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 201 21 40 203 24 minecraft:andesite
execute if score #zs room matches 2 run fill 40 209 29 40 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 22 59 210 22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 207 31 59 207 33 minecraft:andesite
execute if score #zs room matches 2 run fill 59 210 27 59 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 20 59 210 22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 22 59 210 22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 209 31 59 210 32 minecraft:calcite
execute if score #zs room matches 2 run fill 40 209 20 41 210 20 minecraft:tuff
execute if score #zs room matches 2 run fill 56 209 20 57 210 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 48 210 20 52 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 204 20 57 205 20 minecraft:tuff
execute if score #zs room matches 2 run fill 46 209 20 49 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 206 20 54 207 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 206 39 58 206 39 minecraft:tuff
execute if score #zs room matches 2 run fill 56 205 39 56 206 39 minecraft:tuff
execute if score #zs room matches 2 run fill 53 205 39 56 205 39 minecraft:calcite
execute if score #zs room matches 2 run fill 50 210 39 51 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 209 39 48 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 28 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 55 201 31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 55 202 36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 46 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 51 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 51 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 45 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 44 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 54 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 53 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 43 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 47 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 53 208 38 minecraft:short_grass keep
return 3
