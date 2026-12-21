# 구역 건설 (levelup3_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -52 200 -15 -48 200 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -58 200 -17 -56 200 -14 minecraft:packed_mud
execute if score #zs room matches 2 run fill -60 209 -4 -60 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 205 -12 -60 208 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -60 208 -4 -60 209 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 -18 -60 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 209 -12 -60 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 201 -13 -41 210 -13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -41 210 -19 -41 210 -19 minecraft:andesite
execute if score #zs room matches 2 run fill -41 201 -20 -41 203 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 201 -11 -41 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -56 202 -20 -55 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -48 201 -20 -48 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -56 205 -20 -51 205 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -43 201 -20 -43 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -50 201 -20 -46 202 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -52 202 -20 -47 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -55 201 -1 -52 201 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -43 210 -1 -42 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -49 206 -1 -49 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -56 204 -1 -56 206 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -48 210 -1 -47 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -46 205 -1 -42 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -10 -42 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -17 -42 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -14 -44 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -14 -44 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -10 -56 206 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -57 207 -10 -56 207 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -11 -56 206 -11 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -57 207 -11 -56 207 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -55 201 -7 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -42 203 -17 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned -53 201 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -57 201 -14 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -59 201 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -49 201 -5 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned -50 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -59 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -50 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -57 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -47 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -54 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -53 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -57 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -46 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -45 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -57 208 -10 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -56 208 -11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -56 208 -10 minecraft:cherry_leaves[persistent=true] keep
return 3
