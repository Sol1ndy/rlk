# 구역 건설 (levelup7_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 51 28 200 54 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 204 48 20 207 52 minecraft:andesite
execute if score #zs room matches 2 run fill 20 206 57 20 207 59 minecraft:andesite
execute if score #zs room matches 2 run fill 20 207 52 20 207 56 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 47 20 202 49 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 52 20 210 55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 45 20 210 45 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 202 56 39 203 59 minecraft:calcite
execute if score #zs room matches 2 run fill 39 210 55 39 210 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 203 54 39 206 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 49 39 203 49 minecraft:tuff
execute if score #zs room matches 2 run fill 39 202 47 39 203 52 minecraft:tuff
execute if score #zs room matches 2 run fill 39 206 47 39 209 52 minecraft:andesite
execute if score #zs room matches 2 run fill 29 206 40 34 209 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 201 40 36 202 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 210 40 25 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 201 40 28 203 40 minecraft:andesite
execute if score #zs room matches 2 run fill 35 210 40 38 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 209 59 38 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 210 59 33 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 209 59 27 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 209 59 27 210 59 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 23 201 42 23 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 43 22 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 46 25 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 47 21 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 44 21 206 46 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 21 207 44 21 207 46 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 43 21 206 43 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 21 207 43 21 207 43 minecraft:podzol
execute if score #zs room matches 2 run fill 20 186 51 25 199 57 minecraft:stone
execute if score #zs room matches 3 run fill 21 186 52 24 186 56 minecraft:dirt
execute if score #zs room matches 3 run fill 21 187 52 24 188 56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 189 52 24 201 56 minecraft:air
execute if score #zs room matches 3 positioned 30 201 55 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 3 positioned 25 202 48 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 23 202 49 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 34 201 53 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 29 201 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 38 201 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 38 201 53 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 30 201 53 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 28 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 36 201 45 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 run setblock 21 208 43 minecraft:short_grass keep
return 4
