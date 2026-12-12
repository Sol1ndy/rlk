# 구역 건설 (normal11_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -36 200 -35 -35 200 -34 minecraft:gravel
execute if score #zs room matches 2 run fill -32 200 -32 -31 200 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 200 -35 -38 200 -34 minecraft:gravel
execute if score #zs room matches 2 run fill -40 203 -32 -40 203 -32 minecraft:diorite
execute if score #zs room matches 2 run fill -40 210 -22 -40 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -34 -40 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -25 -21 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 204 -37 -21 204 -33 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -35 -21 210 -30 minecraft:diorite
execute if score #zs room matches 2 run fill -29 201 -40 -24 202 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -40 209 -40 -40 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 204 -40 -29 204 -40 minecraft:diorite
execute if score #zs room matches 2 run fill -26 204 -21 -22 207 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -25 209 -21 -23 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 210 -21 -33 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 201 -21 -26 202 -21 minecraft:moss_block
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
execute if score #zs room matches 2 run fill -37 201 -37 -36 207 -37 minecraft:calcite
execute if score #zs room matches 2 run fill -37 208 -37 -36 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -36 -36 207 -36 minecraft:calcite
execute if score #zs room matches 2 run fill -36 208 -36 -36 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 207 -25 minecraft:calcite
execute if score #zs room matches 2 run fill -39 208 -26 -39 208 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -36 -37 207 -36 minecraft:diorite
execute if score #zs room matches 2 run fill -37 208 -36 -37 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 207 -27 minecraft:diorite
execute if score #zs room matches 2 run fill -39 208 -29 -39 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -36 199 -33 -35 199 -31 minecraft:clay
execute if score #zs room matches 2 run fill -36 200 -33 -35 200 -31 minecraft:water
execute if score #zs room matches 2 run fill -37 200 -34 -37 200 -34 minecraft:sand
execute if score #zs room matches 2 run fill -37 200 -30 -37 200 -30 minecraft:sand
execute if score #zs room matches 2 run fill -35 200 -30 -35 200 -30 minecraft:sand
execute if score #zs room matches 2 run setblock -35 200 -31 minecraft:seagrass
execute if score #zs room matches 2 positioned -23 202 -39 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -31 201 -35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -32 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -30 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -26 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -35 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -23 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -27 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -39 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -22 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -39 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -37 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -36 209 -36 minecraft:birch_leaves[persistent=true] keep
return 3
