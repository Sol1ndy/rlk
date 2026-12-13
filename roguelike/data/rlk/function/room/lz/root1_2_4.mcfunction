# 구역 건설 (root1_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 13 -24 200 14 minecraft:packed_mud
execute if score #zs room matches 2 run fill -36 200 9 -34 200 11 minecraft:gravel
execute if score #zs room matches 2 run fill -36 200 15 -35 200 16 minecraft:packed_mud
execute if score #zs room matches 2 run fill -40 209 13 -40 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 2 -40 210 2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 13 -40 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 3 -40 207 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 202 8 -40 204 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 0 -21 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -21 203 9 -21 206 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 7 -21 210 11 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 9 -21 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 201 0 -38 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -37 210 0 -36 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 210 0 -34 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 19 -35 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -32 209 19 -27 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -29 203 19 -27 206 19 minecraft:calcite
execute if score #zs room matches 2 run fill -34 203 19 -29 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 209 19 -22 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -29 201 2 -29 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 6 -39 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 6 -35 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 7 -38 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 1 -39 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 1 -39 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 1 -30 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -31 202 1 -30 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 4 -38 201 6 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 4 -38 202 6 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 4 -32 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 4 -32 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 5 -35 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 5 -35 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 1 -32 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 1 -32 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 3 -35 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 3 -35 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 3 -32 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -32 203 3 -32 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 4 -35 202 4 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 4 -35 203 4 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -27 207 1 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -29 208 1 -27 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 3 -33 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -34 208 3 -33 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -37 204 4 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -34 204 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -23 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -26 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -36 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -28 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -38 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -32 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -34 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -34 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -28 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -27 201 15 run function rlk:room/prop/i_sakura_big
return 3
