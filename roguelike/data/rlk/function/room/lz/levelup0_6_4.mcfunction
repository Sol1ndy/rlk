# 구역 건설 (levelup0_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 44 200 24 47 200 27 minecraft:gravel
execute if score #zs room matches 3 run fill 20 201 32 20 210 32 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 20 201 28 20 210 28 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 29 202 20 33 204 20 minecraft:andesite
execute if score #zs room matches 3 run fill 20 208 20 23 208 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 24 201 20 24 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 37 207 39 38 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 23 205 39 26 205 39 minecraft:calcite
execute if score #zs room matches 3 run fill 23 202 39 24 202 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill 34 210 39 36 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 203 39 39 203 39 minecraft:andesite
execute if score #zs room matches 3 run fill 39 210 39 39 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 26 59 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 33 59 210 33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 201 39 59 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 59 208 34 59 209 35 minecraft:tuff
execute if score #zs room matches 3 run fill 53 210 20 58 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 44 209 20 46 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 206 20 45 206 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 53 209 20 54 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 48 201 20 50 203 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 50 203 20 54 206 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 48 201 39 48 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 40 210 39 45 210 39 minecraft:tuff
execute if score #zs room matches 3 run fill 56 201 39 58 204 39 minecraft:andesite
execute if score #zs room matches 3 run fill 48 201 39 48 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 26 35 201 32 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 27 58 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 28 33 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 29 26 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 56 201 33 56 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 34 201 28 34 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 34 202 28 34 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 29 33 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 29 33 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 38 42 207 38 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 38 208 38 42 208 38 minecraft:podzol
execute if score #zs room matches 3 run fill 47 186 26 55 199 31 minecraft:stone
execute if score #zs room matches 4 run fill 26 186 32 33 199 39 minecraft:stone
execute if score #zs room matches 5 run fill 48 186 27 54 186 30 minecraft:dirt
execute if score #zs room matches 5 run fill 48 187 27 54 188 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 189 27 54 201 30 minecraft:air
execute if score #zs room matches 6 run fill 27 186 33 32 186 38 minecraft:dirt
execute if score #zs room matches 6 run fill 27 187 33 32 188 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 27 189 33 32 201 38 minecraft:air
execute if score #zs room matches 6 positioned 49 201 34 run function rlk:room/prop/i_house_b
execute if score #zs room matches 6 positioned 26 201 32 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 6 positioned 29 201 21 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned 32 201 25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 51 201 26 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned 43 201 23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 52 201 31 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 36 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 57 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 52 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 33 202 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 48 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 53 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 43 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 47 201 27 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 40 201 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 56 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 55 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 57 202 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock 41 209 38 minecraft:cherry_leaves[persistent=true] keep
return 7
