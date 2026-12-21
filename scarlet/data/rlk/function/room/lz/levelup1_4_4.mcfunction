# 구역 건설 (levelup1_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 -28 17 200 -26 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 -24 0 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 -37 0 209 -37 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 -27 0 205 -23 minecraft:calcite
execute if score #zs room matches 2 run fill 0 201 -27 0 203 -27 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 -26 0 209 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -30 19 210 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 205 -39 19 206 -36 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 -40 19 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 207 -29 19 209 -24 minecraft:tuff
execute if score #zs room matches 2 run fill 2 209 -40 2 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -40 3 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 210 -40 16 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 201 -21 10 201 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 -21 4 207 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 209 -21 6 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -39 1 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -39 8 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -39 14 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -38 8 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -38 11 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -38 15 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -37 5 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -37 7 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -37 10 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -37 16 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -36 9 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -36 13 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -39 6 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -39 6 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -38 1 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -38 1 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -38 7 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -38 7 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -37 6 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -37 6 202 -37 minecraft:podzol
execute if score #zs room matches 2 positioned 1 202 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 13 202 -39 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 3 201 -24 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 2 positioned 8 202 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 12 202 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 6 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 17 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 17 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 202 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 7 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 8 201 -29 run function rlk:room/prop/i_flower
return 3
