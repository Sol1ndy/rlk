# 구역 건설 (normal22_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -25 200 28 -23 200 29 minecraft:gravel
execute if score #zs room matches 4 run fill -47 200 2 -46 200 3 minecraft:gravel
execute if score #zs room matches 4 run fill -26 200 25 -23 200 26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -34 200 35 -31 200 36 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 10 -60 208 11 minecraft:tuff
execute if score #zs room matches 4 run fill -60 208 14 -60 208 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 16 -60 204 19 minecraft:calcite
execute if score #zs room matches 4 run fill -60 206 11 -60 206 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 0 -60 206 3 minecraft:tuff
execute if score #zs room matches 4 run fill -58 202 0 -57 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 209 0 -41 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 209 0 -55 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -53 209 0 -51 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 201 0 -53 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -56 210 0 -51 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 202 19 -55 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 209 19 -49 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 210 19 -46 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 202 1 -21 204 1 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 0 -21 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 7 -21 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 202 0 -23 203 0 minecraft:andesite
execute if score #zs room matches 4 run fill -28 201 0 -28 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -27 204 0 -22 206 0 minecraft:calcite
execute if score #zs room matches 4 run fill -31 202 0 -27 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -35 210 0 -35 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 25 -40 210 28 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 34 -40 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill -40 210 30 -40 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 202 25 -40 202 30 minecraft:calcite
execute if score #zs room matches 4 run fill -21 206 30 -21 208 31 minecraft:tuff
execute if score #zs room matches 4 run fill -21 209 29 -21 209 33 minecraft:andesite
execute if score #zs room matches 4 run fill -21 208 36 -21 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill -28 207 39 -25 209 39 minecraft:andesite
execute if score #zs room matches 4 run fill -25 205 39 -23 208 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 208 39 -33 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -32 210 39 -32 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -24 201 1 -24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 3 -50 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 6 -25 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 8 -45 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 9 -48 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 15 -26 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 15 -22 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 16 -24 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 17 -43 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 17 -35 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 17 -23 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 18 -36 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 18 -26 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 19 -37 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 19 -27 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 19 -25 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 20 -31 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 23 -36 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 25 -35 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 26 -33 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 27 -32 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 27 -29 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 1 -22 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 1 -22 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 6 -24 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 6 -24 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 16 -30 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 16 -30 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 17 -33 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 17 -33 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 17 -28 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -29 202 17 -28 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 18 -35 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 18 -35 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 18 -30 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 18 -30 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 18 -27 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -27 202 18 -27 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 19 -34 201 19 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 19 -34 202 19 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 19 -31 201 19 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 19 -31 202 19 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 20 -36 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 20 -36 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 20 -32 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 20 -32 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 23 -34 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 23 -34 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 24 -33 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill -33 202 24 -33 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 18 -31 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -32 203 18 -31 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 19 -32 202 19 minecraft:dirt
execute if score #zs room matches 4 run fill -33 203 19 -32 203 19 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 20 -33 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill -34 203 20 -33 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 23 -33 202 23 minecraft:dirt
execute if score #zs room matches 4 run fill -33 203 23 -33 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 26 -38 206 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -39 207 26 -38 207 27 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 28 -38 206 29 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -39 207 28 -38 207 29 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 10 -36 207 11 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -37 208 10 -36 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill -58 186 0 -52 199 10 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 0 -40 199 6 minecraft:stone
execute if score #zs room matches 4 run fill -58 186 12 -52 199 19 minecraft:stone
execute if score #zs room matches 4 run fill -30 186 29 -21 199 33 minecraft:stone
execute if score #zs room matches 5 run fill -57 186 1 -53 186 9 minecraft:dirt
execute if score #zs room matches 6 run fill -57 187 1 -53 188 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -57 189 1 -53 201 9 minecraft:air
execute if score #zs room matches 8 run fill -47 186 1 -41 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 1 -41 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 1 -41 201 5 minecraft:air
execute if score #zs room matches 9 run fill -57 186 13 -53 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill -57 187 13 -53 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -57 189 13 -53 201 18 minecraft:air
execute if score #zs room matches 10 run fill -29 186 30 -22 186 32 minecraft:dirt
execute if score #zs room matches 10 run fill -29 187 30 -22 188 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -29 189 30 -22 201 32 minecraft:air
execute if score #zs room matches 10 positioned -26 201 24 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 10 positioned -32 201 33 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 10 positioned -35 201 35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -50 201 1 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -55 201 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -24 203 7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -30 201 38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -51 201 11 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -33 204 19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -34 202 26 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -42 201 12 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -37 201 24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -40 201 8 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -30 203 17 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -45 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -22 203 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -30 201 24 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -39 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -50 202 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -56 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -40 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -46 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -57 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -55 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -22 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -26 201 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -27 201 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -51 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -58 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -24 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -59 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -36 202 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -39 201 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -34 203 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -26 201 28 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -56 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -59 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -30 201 35 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -39 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -28 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -54 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -44 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock -39 208 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 208 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 208 26 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 208 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 208 28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 208 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -37 209 11 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 209 10 minecraft:cherry_leaves[persistent=true] keep
return 11
