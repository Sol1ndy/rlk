# 구역 건설 (normal2_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -5 9 200 -4 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 -4 0 210 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -7 0 203 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -2 19 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -4 19 210 -2 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -18 19 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -6 19 205 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 19 208 -16 19 208 -15 minecraft:calcite
execute if score #zs room matches 2 run fill 19 204 -17 19 205 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 7 210 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 209 -20 10 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 206 -20 10 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 15 209 -20 16 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 205 -1 1 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -1 8 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 205 -1 9 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -1 19 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 -1 14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -19 14 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -18 13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -11 5 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -10 5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -6 3 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -10 4 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -10 4 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -8 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -8 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -7 3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -6 1 207 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 1 208 -6 1 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -7 1 207 -7 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 1 208 -7 1 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 207 -4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 1 208 -4 1 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 -20 5 199 -13 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 -19 4 186 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 1 187 -19 4 188 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 -19 4 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 7 202 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 14 201 -15 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 3 positioned 16 201 -17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 4 203 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 15 201 -11 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 3 positioned 4 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 5 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 17 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 17 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 13 202 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 9 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 1 203 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 1 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 4 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 6 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 run setblock 1 209 -7 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 1 209 -4 minecraft:short_grass keep
return 4
