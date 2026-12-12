# 구역 건설 (normal29_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -41 -22 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 -48 -26 200 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -54 -40 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -57 -40 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 202 -44 -40 205 -42 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -49 -40 210 -49 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 202 -56 -40 204 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 -56 -21 210 -55 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -59 -21 210 -58 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -53 -21 210 -48 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 -55 -21 206 -53 minecraft:stone
execute if score #zs room matches 2 run fill -37 210 -60 -34 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 209 -60 -29 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 204 -60 -29 205 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -28 201 -60 -28 210 -60 minecraft:jungle_log
execute if score #zs room matches 2 run fill -35 202 -60 -35 204 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -28 203 -60 -28 204 -60 minecraft:stone
execute if score #zs room matches 2 run fill -36 203 -41 -33 206 -41 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -33 206 -41 -30 207 -41 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -29 210 -41 -24 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 209 -41 -33 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 210 -41 -23 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -25 206 -41 -23 206 -41 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -27 201 -59 -27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -57 -22 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -44 -22 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -43 -24 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -59 -22 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill -26 202 -59 -22 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -43 -22 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill -23 202 -43 -22 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill -34 186 -60 -29 199 -55 minecraft:stone
execute if score #zs room matches 3 run fill -33 186 -59 -30 186 -56 minecraft:dirt
execute if score #zs room matches 3 run fill -33 187 -59 -30 188 -56 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 189 -59 -30 201 -56 minecraft:air
execute if score #zs room matches 3 positioned -29 201 -57 run function rlk:room/prop/sf_rock
execute if score #zs room matches 3 positioned -26 203 -59 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 3 positioned -34 201 -55 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 3 positioned -27 201 -43 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned -27 201 -53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -29 201 -43 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned -29 201 -46 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned -32 201 -59 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned -23 203 -58 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -25 201 -47 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned -38 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -24 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -39 201 -50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -32 201 -45 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned -38 201 -43 run function rlk:room/prop/sf_moss
return 4
