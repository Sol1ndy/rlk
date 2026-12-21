# 구역 건설 (levelup6_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 3 200 -26 7 200 -23 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 -29 13 200 -28 minecraft:gravel
execute if score #zs room matches 2 run fill 0 209 -27 0 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -40 0 208 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 -35 0 208 -31 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -37 0 210 -37 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 -29 19 210 -29 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 201 -21 19 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 205 -31 19 205 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 -32 19 210 -27 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 -33 19 206 -28 minecraft:tuff
execute if score #zs room matches 2 run fill 2 204 -40 3 207 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 210 -40 3 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 210 -40 16 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 210 -40 10 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 210 -21 7 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 0 203 -21 2 204 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 12 206 -21 12 209 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 11 208 -21 16 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 1 210 -21 1 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 202 -21 17 203 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -39 2 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -39 9 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -37 5 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -35 8 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -39 4 201 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 3 202 -39 4 202 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -39 8 201 -36 minecraft:dirt
execute if score #zs room matches 3 run fill 8 202 -39 8 202 -36 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -38 5 201 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 5 202 -38 5 202 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -37 6 201 -37 minecraft:dirt
execute if score #zs room matches 3 run fill 6 202 -37 6 202 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -36 7 201 -36 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 -36 7 202 -36 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -39 7 202 -39 minecraft:dirt
execute if score #zs room matches 3 run fill 5 203 -39 7 203 -39 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -38 7 202 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 6 203 -38 7 203 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -37 7 202 -37 minecraft:dirt
execute if score #zs room matches 3 run fill 7 203 -37 7 203 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 11 186 -40 16 199 -35 minecraft:stone
execute if score #zs room matches 3 run fill 12 186 -39 15 186 -36 minecraft:dirt
execute if score #zs room matches 3 run fill 12 187 -39 15 188 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 189 -39 15 201 -36 minecraft:air
execute if score #zs room matches 3 positioned 18 201 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 16 201 -30 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 3 positioned 1 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 10 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 7 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 13 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 2 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 5 203 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 3 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 15 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 16 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 2 201 -30 run function rlk:room/prop/i_petal
return 4
