# 구역 건설 (normal29_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 -27 -26 200 -25 minecraft:packed_mud
execute if score #zs room matches 2 run fill -40 210 -28 -40 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -40 -40 210 -38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -30 -40 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 -29 -40 209 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -28 -40 210 -28 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 201 -40 -21 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 203 -24 -21 206 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 204 -37 -21 206 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -21 210 -33 -21 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 -40 -37 210 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -36 201 -40 -36 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -29 210 -40 -28 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -21 -35 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -31 210 -21 -27 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 210 -21 -26 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -37 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -24 201 -36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -37 204 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -37 201 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -30 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -24 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -27 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -34 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -39 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -34 201 -30 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock -39 208 -27 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -39 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 208 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 208 -24 minecraft:short_grass keep
return 3
