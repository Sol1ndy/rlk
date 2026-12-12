# 구역 건설 (levelup2_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -33 -9 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -7 200 -31 -3 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 -40 -20 205 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -29 -20 207 -25 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 -34 -20 207 -29 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -32 -20 204 -28 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 -39 -20 208 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 -26 -20 202 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -35 -1 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -33 -1 208 -32 minecraft:andesite
execute if score #zs room matches 2 run fill -1 206 -36 -1 208 -31 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -39 -1 210 -38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -39 -1 206 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -32 -1 210 -29 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 202 -40 -16 204 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -6 210 -40 -5 210 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -16 201 -40 -16 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -11 209 -40 -11 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 204 -21 -8 204 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -18 203 -21 -15 204 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 210 -21 -2 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -9 204 -21 -6 206 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -17 209 -21 -13 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 206 -21 -16 209 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 2 positioned -9 202 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -14 201 -39 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned -12 201 -36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned -4 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -6 203 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -8 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -19 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -15 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -3 207 -39 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -2 207 -39 minecraft:cherry_leaves[persistent=true] keep
return 3
