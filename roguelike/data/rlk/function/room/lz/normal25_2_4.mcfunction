# 구역 건설 (normal25_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -27 200 14 -23 200 15 minecraft:packed_mud
execute if score #zs room matches 3 run fill -27 200 -7 -26 200 -4 minecraft:packed_mud
execute if score #zs room matches 3 run fill -34 200 13 -30 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill -26 200 6 -22 200 8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -25 200 14 -24 200 15 minecraft:packed_mud
execute if score #zs room matches 3 run fill -40 210 -17 -40 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 -15 -40 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 202 -9 -40 203 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 209 -8 -21 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -19 -21 210 -19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -21 201 -6 -21 210 -6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -21 210 -14 -21 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 201 -20 -29 202 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -28 210 -20 -24 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -25 201 -20 -25 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -30 210 -20 -30 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -26 201 -20 -26 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -40 204 15 -40 205 17 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 209 9 -40 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 8 -21 202 13 minecraft:andesite
execute if score #zs room matches 3 run fill -21 209 3 -21 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 12 -21 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -21 210 15 -21 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 208 14 -21 209 14 minecraft:calcite
execute if score #zs room matches 3 run fill -22 204 19 -22 204 19 minecraft:andesite
execute if score #zs room matches 3 run fill -26 210 19 -24 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 204 19 -34 204 19 minecraft:andesite
execute if score #zs room matches 3 run fill -29 209 19 -24 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -32 201 19 -32 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -36 210 19 -31 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -3 -35 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -2 -35 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 5 -38 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 6 -33 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -2 -36 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -2 -36 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -1 -36 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -1 -36 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 6 -36 207 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -1 -37 207 4 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -39 208 -1 -37 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 5 -36 207 5 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 6 -37 207 6 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -31 186 7 -27 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -38 186 9 -33 199 17 minecraft:stone
execute if score #zs room matches 5 run fill -30 186 8 -28 186 18 minecraft:dirt
execute if score #zs room matches 5 run fill -30 187 8 -28 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 189 8 -28 201 18 minecraft:air
execute if score #zs room matches 6 run fill -37 186 10 -34 186 16 minecraft:dirt
execute if score #zs room matches 6 run fill -37 187 10 -34 188 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 189 10 -34 201 16 minecraft:air
execute if score #zs room matches 6 positioned -28 201 -13 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 6 positioned -33 201 -12 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned -25 201 -4 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -26 201 -17 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned -32 201 -19 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 6 positioned -33 201 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -33 201 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -37 201 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -37 201 -17 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -25 201 -1 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -31 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -30 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -32 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -37 203 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -24 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -33 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -31 201 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -23 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -23 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -26 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -36 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -24 201 -1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -22 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -26 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -27 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -27 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -32 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock -39 209 0 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -39 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -38 209 -1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -37 209 3 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -37 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -36 209 5 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -32 201 -6 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 7 positioned -29 201 -15 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 7 positioned -29 201 -7 run function rlk:room/prop/i_sakura
return 7
