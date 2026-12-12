# 구역 건설 (normal11_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 27 -27 200 28 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 200 25 -30 200 28 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 200 26 -28 200 27 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 202 29 -40 203 29 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 204 34 -40 207 37 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 33 -40 206 37 minecraft:calcite
execute if score #zs room matches 2 run fill -40 209 28 -40 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 30 -40 210 33 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 30 -40 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 34 -21 202 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 201 33 -21 201 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 205 25 -21 207 30 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 25 -21 210 26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 201 20 -22 202 20 minecraft:andesite
execute if score #zs room matches 2 run fill -27 210 20 -22 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 203 20 -32 203 20 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 39 -30 203 39 minecraft:tuff
execute if score #zs room matches 2 run fill -23 207 39 -22 209 39 minecraft:tuff
execute if score #zs room matches 2 run fill -40 209 39 -38 209 39 minecraft:andesite
execute if score #zs room matches 2 run fill -23 210 39 -23 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -34 202 39 -33 205 39 minecraft:tuff
execute if score #zs room matches 2 run fill -35 210 39 -31 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -29 201 35 -27 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 36 -22 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 38 -30 206 38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -34 207 38 -30 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -22 202 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -24 201 23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -37 201 23 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 2 positioned -35 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -24 201 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -27 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -32 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -38 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -34 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -29 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -39 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -34 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -38 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -33 208 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -31 208 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -30 208 38 minecraft:short_grass keep
return 3
