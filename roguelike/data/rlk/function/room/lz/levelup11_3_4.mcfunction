# 구역 건설 (levelup11_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 40 -21 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 41 -21 208 58 minecraft:air
execute if score #zs room matches 1 run fill -39 209 41 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 3 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -11 200 55 -10 200 57 minecraft:gravel
execute if score #zs room matches 3 run fill -38 200 49 -35 200 51 minecraft:moss_block
execute if score #zs room matches 3 run fill -38 200 52 -36 200 55 minecraft:packed_mud
execute if score #zs room matches 3 run fill -18 200 55 -14 200 56 minecraft:gravel
execute if score #zs room matches 3 run fill -40 210 48 -40 210 52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 207 49 -40 209 50 minecraft:tuff
execute if score #zs room matches 3 run fill -40 209 45 -40 210 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 53 -40 210 53 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -40 208 40 -37 210 40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -22 202 40 -21 204 40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -38 209 40 -35 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -24 203 40 -23 204 40 minecraft:tuff
execute if score #zs room matches 3 run fill -23 201 40 -21 201 40 minecraft:andesite
execute if score #zs room matches 3 run fill -32 201 59 -27 201 59 minecraft:andesite
execute if score #zs room matches 3 run fill -40 210 59 -37 210 59 minecraft:andesite
execute if score #zs room matches 3 run fill -40 210 59 -35 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 208 59 -28 209 59 minecraft:tuff
execute if score #zs room matches 3 run fill -38 201 59 -38 202 59 minecraft:andesite
execute if score #zs room matches 3 run fill -1 208 48 -1 210 51 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 204 44 -1 205 44 minecraft:andesite
execute if score #zs room matches 3 run fill -1 201 44 -1 210 44 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -4 201 40 -4 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -11 209 40 -11 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 206 40 -17 209 40 minecraft:andesite
execute if score #zs room matches 3 run fill -13 201 59 -13 201 59 minecraft:tuff
execute if score #zs room matches 3 run fill -4 204 59 -2 206 59 minecraft:moss_block
execute if score #zs room matches 3 run fill -18 202 59 -15 203 59 minecraft:cobblestone
execute if score #zs room matches 3 run fill -17 210 59 -12 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 40 -21 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 41 -21 210 58 minecraft:air
execute if score #zs room matches 3 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 3 run fill -18 201 41 -18 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 42 -6 201 43 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 44 -17 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 44 -7 201 47 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 45 -16 201 45 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 45 -8 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 46 -15 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 47 -14 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 47 -9 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 48 -11 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 49 -10 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 50 -25 201 50 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 51 -28 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 51 -25 201 54 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 52 -29 201 52 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 53 -31 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 55 -23 201 55 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 56 -23 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 57 -30 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 57 -24 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill -29 201 58 -28 201 58 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 41 -9 201 46 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 41 -9 202 46 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 42 -8 201 44 minecraft:dirt
execute if score #zs room matches 3 run fill -8 202 42 -8 202 44 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 44 -12 201 44 minecraft:dirt
execute if score #zs room matches 3 run fill -16 202 44 -12 202 44 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 45 -12 201 45 minecraft:dirt
execute if score #zs room matches 3 run fill -15 202 45 -12 202 45 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 46 -12 201 46 minecraft:dirt
execute if score #zs room matches 3 run fill -14 202 46 -12 202 46 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 47 -11 201 47 minecraft:dirt
execute if score #zs room matches 3 run fill -13 202 47 -11 202 47 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 51 -26 201 51 minecraft:dirt
execute if score #zs room matches 3 run fill -27 202 51 -26 202 51 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 52 -28 201 52 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 52 -28 202 52 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 52 -26 201 54 minecraft:dirt
execute if score #zs room matches 4 run fill -26 202 52 -26 202 54 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 53 -30 201 53 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 53 -30 202 53 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 55 -30 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 55 -30 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 55 -25 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -25 202 55 -25 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 56 -29 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -29 202 56 -29 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 56 -24 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 56 -24 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 57 -26 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 57 -26 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 52 -27 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -27 203 52 -27 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 53 -28 202 53 minecraft:dirt
execute if score #zs room matches 4 run fill -28 203 53 -28 203 53 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 55 -28 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -28 203 55 -28 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 55 -26 202 56 minecraft:dirt
execute if score #zs room matches 4 run fill -26 203 55 -26 203 56 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 51 -11 206 52 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -12 207 51 -11 207 52 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 41 -13 207 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -15 208 41 -13 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 58 -25 207 58 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -27 208 58 -25 208 58 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 41 -16 207 43 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -17 208 41 -16 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 41 -12 207 43 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -12 208 41 -12 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 53 -29 207 55 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -29 208 53 -29 208 55 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 54 -30 207 54 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -30 208 54 -30 208 54 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 54 -28 207 54 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -28 208 54 -28 208 54 minecraft:podzol
execute if score #zs room matches 4 run fill -40 186 46 -30 199 50 minecraft:stone
execute if score #zs room matches 5 run fill -40 186 51 -34 199 59 minecraft:stone
execute if score #zs room matches 5 run fill -39 186 47 -31 186 49 minecraft:dirt
execute if score #zs room matches 5 run fill -39 187 47 -31 188 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 189 47 -31 201 49 minecraft:air
execute if score #zs room matches 6 run fill -39 186 52 -35 186 58 minecraft:dirt
execute if score #zs room matches 6 run fill -39 187 52 -35 188 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -39 189 52 -35 201 58 minecraft:air
execute if score #zs room matches 6 positioned -10 203 46 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -7 201 52 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned -10 202 49 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -7 202 43 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -13 201 55 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned -19 201 55 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -37 201 43 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -21 201 44 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -4 201 43 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -8 202 41 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -13 201 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -22 201 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -37 201 41 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -19 201 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -7 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -11 203 42 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -23 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -7 201 48 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -6 201 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -9 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -7 201 54 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -10 203 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -25 203 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -23 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -6 201 56 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -28 203 52 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 run setblock -30 209 54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -29 209 53 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -29 209 54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -29 209 55 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -28 209 54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -27 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -26 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -17 209 42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -17 209 43 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -15 209 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 209 42 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 209 43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 43 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -12 209 42 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 208 51 minecraft:cherry_leaves[persistent=true] keep
return 7
