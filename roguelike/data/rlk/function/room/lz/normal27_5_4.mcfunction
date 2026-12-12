# 구역 건설 (normal27_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 52 200 -28 55 200 -27 minecraft:gravel
execute if score #zs room matches 3 run fill 46 200 -21 47 200 -19 minecraft:gravel
execute if score #zs room matches 3 run fill 54 200 -13 55 200 -12 minecraft:packed_mud
execute if score #zs room matches 3 run fill 52 200 -37 54 200 -36 minecraft:gravel
execute if score #zs room matches 3 run fill 57 200 -5 58 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -25 40 210 -25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 40 210 -37 40 210 -34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 201 -37 59 210 -37 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 59 201 -37 59 202 -35 minecraft:andesite
execute if score #zs room matches 3 run fill 59 205 -40 59 205 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 201 -22 59 210 -22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 59 201 -27 59 201 -27 minecraft:calcite
execute if score #zs room matches 3 run fill 59 209 -29 59 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 58 210 -40 59 210 -40 minecraft:andesite
execute if score #zs room matches 3 run fill 50 210 -40 55 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 49 201 -40 54 203 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 46 204 -40 49 204 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 209 -5 40 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 208 -7 40 208 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 204 -2 59 206 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 -17 59 210 -17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 54 210 -1 59 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 47 208 -1 48 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 45 201 -39 46 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -37 44 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -36 46 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -31 49 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -30 46 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 -30 50 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -28 48 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -24 45 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -21 45 201 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -15 47 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -14 47 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -13 41 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -13 46 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -12 44 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -11 45 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -39 44 201 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 41 202 -39 44 202 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 44 201 -21 44 201 -13 minecraft:dirt
execute if score #zs room matches 3 run fill 44 202 -21 44 202 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -18 43 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 41 202 -18 43 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -15 45 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 45 202 -15 45 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -14 46 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 46 202 -14 46 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -13 43 201 -13 minecraft:dirt
execute if score #zs room matches 3 run fill 42 202 -13 43 202 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -30 47 206 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 47 207 -30 47 207 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 48 201 -30 48 206 -29 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 48 207 -30 48 207 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -21 41 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 41 208 -21 41 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -21 43 207 -19 minecraft:stone_bricks
execute if score #zs room matches 3 run fill 42 208 -21 43 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 52 186 -31 57 199 -26 minecraft:stone
execute if score #zs room matches 4 run fill 49 186 -15 54 199 -9 minecraft:stone
execute if score #zs room matches 5 run fill 53 186 -30 56 186 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 53 187 -30 56 188 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 189 -30 56 201 -27 minecraft:air
execute if score #zs room matches 5 run fill 50 186 -14 53 186 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 50 187 -14 53 188 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 189 -14 53 201 -10 minecraft:air
execute if score #zs room matches 5 positioned 53 201 -35 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 5 positioned 44 202 -23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 52 201 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 43 203 -16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 41 201 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 46 202 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 44 202 -37 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned 44 201 -10 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 45 203 -14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 55 201 -20 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned 58 201 -14 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 43 201 -6 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 56 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 50 202 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 56 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 42 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 52 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 48 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 47 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 41 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 57 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 43 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 46 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 48 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 55 201 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 53 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 46 202 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 43 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 57 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 42 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 43 202 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 run setblock 41 209 -20 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 42 209 -20 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 43 209 -21 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 43 209 -20 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 43 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 208 -30 minecraft:short_grass keep
return 6
