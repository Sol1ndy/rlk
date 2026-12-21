# 구역 건설 (normal11_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 -32 -38 200 -31 minecraft:gravel
execute if score #zs room matches 2 run fill -28 200 -31 -27 200 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -32 -40 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -29 -40 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -26 -40 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 203 -33 -40 203 -28 minecraft:andesite
execute if score #zs room matches 2 run fill -40 207 -27 -40 208 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -37 -21 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -25 -21 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 -27 -21 209 -24 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 -36 -21 210 -31 minecraft:andesite
execute if score #zs room matches 2 run fill -21 205 -37 -21 205 -37 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 204 -24 -21 206 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 210 -40 -24 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 201 -40 -27 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -38 201 -40 -38 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -31 209 -40 -31 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 207 -21 -33 208 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -29 209 -21 -26 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 209 -21 -35 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -39 -27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -39 -22 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -37 -29 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -37 -23 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -36 -27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -28 -37 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -24 -39 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -39 -24 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -39 -24 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -38 -27 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 -38 -27 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -38 -23 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -38 -23 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -36 -37 207 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -37 208 -36 -37 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 207 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -39 208 -29 -39 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -37 -36 207 -37 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -37 208 -37 -36 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -36 -36 207 -36 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -36 208 -36 -36 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 207 -25 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -39 208 -26 -39 208 -25 minecraft:podzol
execute if score #zs room matches 2 positioned -31 201 -36 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned -37 202 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -38 202 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -23 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -28 202 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -23 203 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -23 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -31 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -39 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 209 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -37 209 -37 minecraft:short_grass keep
return 3
