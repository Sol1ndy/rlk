# 구역 건설 (normal24_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 -15 -28 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -34 200 -15 -31 200 -13 minecraft:packed_mud
execute if score #zs room matches 2 run fill -35 200 -5 -32 200 -2 minecraft:packed_mud
execute if score #zs room matches 2 run fill -40 204 -11 -40 206 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 -12 -40 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -16 -40 210 -11 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -11 -40 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -13 -40 210 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -16 -21 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -15 -21 210 -15 minecraft:jungle_log
execute if score #zs room matches 2 run fill -21 209 -18 -21 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -17 -21 201 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -35 205 -20 -32 206 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -34 209 -20 -30 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 210 -20 -26 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 204 -20 -21 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -28 209 -1 -27 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 209 -1 -30 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 203 -1 -35 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill -30 204 -1 -30 207 -1 minecraft:stone
execute if score #zs room matches 2 run fill -28 207 -1 -24 207 -1 minecraft:stone
execute if score #zs room matches 2 run fill -27 205 -1 -23 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -37 201 -19 -37 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -36 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -8 -36 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -19 -38 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -15 -37 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -15 -37 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -38 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -13 -38 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -9 -38 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -9 -38 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -19 -39 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -39 203 -19 -39 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -15 -38 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 -15 -38 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -9 -39 207 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 208 -9 -39 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:podzol
execute if score #zs room matches 2 positioned -24 201 -4 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -37 203 -12 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned -37 203 -15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -37 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -35 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -39 203 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -31 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -38 202 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -33 201 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -29 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -22 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -31 201 -18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -29 201 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 run setblock -39 209 -9 minecraft:fern keep
execute if score #zs room matches 2 run setblock -39 209 -7 minecraft:fern keep
execute if score #zs room matches 2 run setblock -39 209 -6 minecraft:jungle_leaves[persistent=true] keep
return 3
