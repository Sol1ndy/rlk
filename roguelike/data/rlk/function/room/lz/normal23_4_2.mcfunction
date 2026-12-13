# 구역 건설 (normal23_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 -36 -28 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -33 200 -38 -32 200 -36 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -34 -40 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 -38 -40 207 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -27 -40 205 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 201 -24 -40 210 -24 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 210 -38 -21 210 -36 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -29 -21 210 -29 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 209 -30 -21 210 -30 minecraft:stone
execute if score #zs room matches 2 run fill -32 210 -40 -29 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 206 -40 -27 207 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -33 208 -40 -31 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 207 -21 -32 210 -21 minecraft:stone
execute if score #zs room matches 2 run fill -26 209 -21 -21 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -36 209 -21 -36 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 209 -21 -28 210 -21 minecraft:stone
execute if score #zs room matches 2 run fill -35 205 -21 -33 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -24 201 -36 -23 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -35 -22 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -34 -25 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -26 -24 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -24 -22 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -34 -23 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -34 -23 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -33 -22 201 -25 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -33 -22 202 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -26 -23 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -26 -23 202 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -24 203 -29 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 2 positioned -30 201 -31 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -32 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -33 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -39 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -27 201 -23 run function rlk:room/prop/f_grass
return 3
