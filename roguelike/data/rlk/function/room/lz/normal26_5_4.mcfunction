# 구역 건설 (normal26_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 46 200 29 49 200 31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 45 200 56 48 200 57 minecraft:gravel
execute if score #zs room matches 4 run fill 51 200 39 55 200 40 minecraft:packed_mud
execute if score #zs room matches 4 run fill 27 200 24 30 200 25 minecraft:gravel
execute if score #zs room matches 4 run fill 20 201 23 20 210 23 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 210 20 20 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 34 20 204 36 minecraft:tuff
execute if score #zs room matches 4 run fill 20 210 31 20 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 210 20 29 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 37 201 20 37 204 20 minecraft:andesite
execute if score #zs room matches 4 run fill 25 201 20 29 204 20 minecraft:andesite
execute if score #zs room matches 4 run fill 33 210 20 38 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 201 39 22 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 209 39 21 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 209 39 31 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 209 39 24 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 209 39 33 209 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 210 21 59 210 26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 27 59 201 27 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 30 59 210 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 21 59 201 25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 210 20 42 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 201 20 50 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 40 201 40 40 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 40 209 43 40 210 46 minecraft:andesite
execute if score #zs room matches 4 run fill 40 210 44 40 210 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 202 46 40 203 47 minecraft:andesite
execute if score #zs room matches 4 run fill 40 205 52 40 207 52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 207 45 59 208 45 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 55 59 210 57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 49 59 209 49 minecraft:tuff
execute if score #zs room matches 4 run fill 59 207 40 59 207 40 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 47 59 210 52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 49 59 210 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 202 59 50 204 59 minecraft:andesite
execute if score #zs room matches 4 run fill 45 201 59 48 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 51 205 59 51 206 59 minecraft:calcite
execute if score #zs room matches 4 run fill 45 210 59 45 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 21 41 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 21 49 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 24 42 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 24 48 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 25 47 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 26 28 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 27 28 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 28 22 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 28 27 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 29 26 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 32 41 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 33 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 34 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 34 44 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 35 37 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 35 43 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 36 45 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 43 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 38 42 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 41 41 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 47 42 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 49 42 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 58 41 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 21 22 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 21 48 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 21 48 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 23 43 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 23 43 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 23 47 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 23 47 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 24 44 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 24 44 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 27 25 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 27 25 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 39 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 34 41 202 39 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 35 39 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 35 39 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 35 42 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 36 43 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 36 43 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 40 41 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 40 41 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 49 41 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 49 41 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 21 47 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill 43 203 21 47 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 23 44 202 23 minecraft:dirt
execute if score #zs room matches 4 run fill 44 203 23 44 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 48 53 206 48 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 52 207 48 53 207 48 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 47 53 206 47 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 52 207 47 53 207 47 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 24 46 207 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 45 208 24 46 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 27 24 207 28 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 24 208 27 24 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 27 30 207 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 36 35 207 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 34 208 36 35 208 37 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 40 58 207 41 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 56 208 40 58 208 41 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 42 56 207 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 56 208 42 56 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 23 46 207 23 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 45 208 23 46 208 23 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 27 23 207 28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 23 208 27 23 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 27 29 207 28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 29 208 27 29 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 28 30 207 28 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 30 208 28 30 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 36 37 207 38 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 36 208 36 37 208 38 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 38 35 207 38 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 34 208 38 35 208 38 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 42 58 207 44 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 57 208 42 58 208 44 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 44 56 207 44 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 56 208 44 56 208 44 minecraft:podzol
execute if score #zs room matches 4 run fill 20 186 31 27 199 39 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 39 49 199 48 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 47 48 199 50 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 52 48 199 59 minecraft:stone
execute if score #zs room matches 5 run fill 21 186 32 26 186 38 minecraft:dirt
execute if score #zs room matches 6 run fill 21 187 32 26 188 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 8 run fill 45 186 40 48 186 47 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 40 48 188 47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 9 run fill 45 186 48 47 186 49 minecraft:dirt
execute if score #zs room matches 9 run fill 45 187 48 47 188 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 9 run fill 45 186 53 47 186 58 minecraft:dirt
execute if score #zs room matches 9 run fill 45 187 53 47 188 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 9 positioned 55 201 54 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 9 positioned 43 201 26 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 29 201 34 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 41 201 30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 38 201 23 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 49 201 41 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 34 201 31 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 48 201 36 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 34 201 27 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned 43 201 38 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 51 201 45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 54 201 56 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 27 201 30 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 48 201 52 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 55 201 33 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned 43 202 33 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 37 201 31 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 53 201 41 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 42 203 36 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 48 201 45 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 38 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 27 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 27 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 46 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 45 201 56 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 25 202 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 51 201 55 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 49 202 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 45 201 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 55 201 43 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 38 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 46 201 48 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 45 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 31 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 53 201 40 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 56 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 44 201 46 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 21 203 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 53 201 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 45 202 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 45 202 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 run setblock 23 209 27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 23 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 34 209 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 34 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 35 209 36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 36 209 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 36 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 37 209 36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 37 209 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 46 209 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 208 47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 53 208 48 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 56 209 40 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 56 209 43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 57 209 40 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 57 209 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 57 209 43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 57 209 44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 209 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 209 43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 209 44 minecraft:cherry_leaves[persistent=true] keep
return 10
