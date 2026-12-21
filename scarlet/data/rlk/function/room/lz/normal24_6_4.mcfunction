# 구역 건설 (normal24_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -47 200 1 -46 200 2 minecraft:packed_mud
execute if score #zs room matches 3 run fill -26 200 11 -25 200 12 minecraft:moss_block
execute if score #zs room matches 3 run fill -31 200 1 -27 200 3 minecraft:gravel
execute if score #zs room matches 3 run fill -60 202 8 -60 204 12 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 210 9 -60 210 11 minecraft:tuff
execute if score #zs room matches 3 run fill -60 206 12 -60 209 13 minecraft:calcite
execute if score #zs room matches 3 run fill -47 203 0 -42 203 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -46 201 0 -46 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -59 207 0 -56 207 0 minecraft:andesite
execute if score #zs room matches 3 run fill -46 207 0 -43 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -54 209 19 -54 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -48 206 19 -45 208 19 minecraft:tuff
execute if score #zs room matches 3 run fill -58 210 19 -58 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -55 210 19 -51 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -47 209 19 -43 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -50 210 19 -45 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 6 -21 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 205 6 -21 205 10 minecraft:calcite
execute if score #zs room matches 3 run fill -21 210 17 -21 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 17 -21 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 208 9 -21 208 9 minecraft:tuff
execute if score #zs room matches 3 run fill -21 205 0 -21 208 1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -37 201 0 -34 203 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 203 0 -29 206 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -36 201 0 -33 201 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 206 0 -35 208 0 minecraft:calcite
execute if score #zs room matches 4 run fill -26 201 19 -26 201 19 minecraft:andesite
execute if score #zs room matches 4 run fill -24 209 19 -22 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 202 19 -25 205 19 minecraft:tuff
execute if score #zs room matches 4 run fill -26 210 19 -22 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 19 -37 201 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -26 203 19 -23 206 19 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -52 201 3 -48 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 4 -53 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 5 -54 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 5 -52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 5 -46 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 6 -30 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 7 -56 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 7 -35 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 7 -29 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 8 -52 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 8 -30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -33 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 11 -46 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 12 -47 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 13 -48 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 14 -49 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 16 -53 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 5 -49 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 5 -49 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 6 -52 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 6 -52 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 6 -48 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 6 -48 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 7 -47 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 7 -47 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 8 -46 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 8 -46 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -50 206 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -51 207 1 -50 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 1 -52 206 1 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -52 207 1 -52 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 206 9 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -34 207 8 -33 207 9 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 14 -26 206 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -27 207 14 -26 207 15 minecraft:podzol
execute if score #zs room matches 4 positioned -38 201 15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 4 positioned -37 201 18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -52 203 6 run function rlk:room/prop/i_rock
execute if score #zs room matches 4 positioned -22 201 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -42 201 18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -45 202 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -26 201 10 run function rlk:room/prop/i_sakura
execute if score #zs room matches 4 positioned -55 201 10 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 4 positioned -31 202 11 run function rlk:room/prop/i_rock
execute if score #zs room matches 4 positioned -48 203 7 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -35 201 16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -45 202 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -30 202 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -29 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -51 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -28 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -39 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -29 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -51 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -35 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -51 203 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -24 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -41 201 17 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -53 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -54 202 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -28 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -55 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -38 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 run setblock -52 208 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -50 208 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -27 208 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -25 201 8 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 5 positioned -26 201 8 run function rlk:room/prop/i_petal
return 5
