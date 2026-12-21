# 구역 건설 (normal26_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -38 200 -24 -34 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 201 -33 -40 210 -33 minecraft:jungle_log
execute if score #zs room matches 2 run fill -40 201 -30 -40 201 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 204 -31 -40 204 -27 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 -32 -40 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 -35 -40 207 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 204 -39 -21 206 -38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 -24 -21 210 -24 minecraft:jungle_log
execute if score #zs room matches 2 run fill -21 206 -40 -21 208 -37 minecraft:stone
execute if score #zs room matches 2 run fill -21 210 -26 -21 210 -23 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 -29 -21 202 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 -37 -21 210 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 210 -40 -39 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 205 -40 -37 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -36 207 -40 -31 210 -40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -32 209 -40 -29 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 210 -40 -24 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 210 -21 -37 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 209 -21 -26 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 201 -21 -39 210 -21 minecraft:jungle_log
execute if score #zs room matches 2 run fill -32 206 -21 -32 208 -21 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -29 203 -21 -24 206 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 210 -21 -31 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -34 201 -39 -34 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -39 -25 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -37 -22 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -36 -30 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -35 -31 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -39 -30 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -39 -30 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -39 -23 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -39 -23 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -38 -22 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -37 -33 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -37 -33 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -37 -30 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -37 -30 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -39 -22 202 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -22 203 -39 -22 203 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 206 -27 minecraft:stone
execute if score #zs room matches 3 run fill -39 207 -29 -39 207 -27 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -37 -31 207 -36 minecraft:stone
execute if score #zs room matches 3 run fill -32 208 -37 -31 208 -36 minecraft:podzol
execute if score #zs room matches 3 run fill -40 186 -40 -36 199 -33 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -39 -37 186 -34 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 -39 -37 188 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -39 -37 201 -34 minecraft:air
execute if score #zs room matches 3 positioned -36 201 -37 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 3 positioned -26 201 -31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned -36 201 -32 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned -37 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -39 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -30 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -35 201 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned -25 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned -30 201 -32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 run setblock -39 208 -29 minecraft:fern keep
execute if score #zs room matches 3 run setblock -39 208 -27 minecraft:fern keep
execute if score #zs room matches 4 positioned -35 201 -27 run function rlk:room/prop/sf_tree
execute if score #zs room matches 4 positioned -36 201 -27 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -37 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -35 201 -28 run function rlk:room/prop/sf_flower
return 4
