# 구역 건설 (normal10_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -19 200 -28 -17 200 -26 minecraft:gravel
execute if score #zs room matches 2 run fill -19 200 -29 -16 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 205 -36 -20 207 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -28 -20 206 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -36 -20 210 -36 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 201 -26 -20 202 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -38 -20 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -23 -20 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -25 -1 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -37 -1 201 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -25 -1 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 -26 -1 209 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 210 -40 -15 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 203 -40 -15 204 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -19 210 -40 -14 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 202 -40 -8 205 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 209 -40 -3 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 210 -40 -3 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 209 -21 -8 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 -21 -13 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -15 206 -21 -14 208 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 205 -21 -13 205 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -9 209 -21 -4 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 -22 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned -8 201 -24 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -16 204 -22 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -12 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 204 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -19 202 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -5 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -39 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -6 201 -23 run function rlk:room/prop/i_petal
return 3
