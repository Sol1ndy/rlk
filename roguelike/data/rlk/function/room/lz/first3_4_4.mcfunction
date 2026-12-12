# 구역 건설 (first3_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -38 200 -7 -37 200 -5 minecraft:packed_mud
execute if score #zs room matches 2 run fill -30 200 -10 -29 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill -40 207 -9 -40 210 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -10 -40 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 203 -15 -40 204 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 -1 -40 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 -6 -40 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 -12 -40 210 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 -12 -21 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 -11 -21 202 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -11 -21 210 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -17 -21 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -20 -21 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 -19 -21 210 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -34 208 -20 -33 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -29 203 -20 -24 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -26 204 -20 -23 205 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -29 209 -20 -27 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -20 -38 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -29 203 -1 -28 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -30 207 -1 -26 209 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -27 207 -1 -23 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -29 206 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -30 207 -17 -29 207 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -27 208 -19 -25 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -19 -22 207 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -24 208 -19 -22 208 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -32 201 -5 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned -37 201 -19 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned -23 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -30 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -23 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -37 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -37 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -29 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -36 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -30 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -30 208 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -30 208 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -29 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -29 208 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -27 209 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -25 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -22 209 -19 minecraft:cherry_leaves[persistent=true] keep
return 3
