# 구역 건설 (normal23_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 -26 -26 200 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 200 -30 -33 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 201 -28 -40 210 -28 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 210 -26 -40 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -27 -40 210 -24 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -26 -40 210 -23 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -22 -40 210 -22 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 209 -30 -40 210 -25 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -31 -21 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -26 -21 210 -24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -27 -21 210 -27 minecraft:jungle_log
execute if score #zs room matches 2 run fill -21 208 -27 -21 208 -26 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -21 206 -30 -21 209 -28 minecraft:stone
execute if score #zs room matches 2 run fill -21 210 -37 -21 210 -37 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 202 -40 -29 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -36 210 -40 -32 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 209 -40 -28 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 209 -40 -29 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -40 -38 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -24 210 -21 -24 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 202 -21 -25 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -38 201 -21 -38 210 -21 minecraft:jungle_log
execute if score #zs room matches 2 run fill -37 209 -21 -33 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 209 -21 -24 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 201 -21 -30 210 -21 minecraft:jungle_log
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
execute if score #zs room matches 2 positioned -22 203 -27 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -37 201 -24 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -39 201 -39 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned -35 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -30 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -37 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -39 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -31 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -34 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -38 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -25 202 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -31 201 -31 run function rlk:room/prop/sf_moss
return 3
