# 구역 건설 (normal24_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 -4 -25 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 203 -18 -40 205 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 203 -18 -40 204 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -40 203 -13 -40 203 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -2 -40 202 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 209 -5 -40 209 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 -15 -40 210 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 204 -17 -21 207 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -7 -21 201 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -15 -21 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 -20 -37 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 210 -20 -31 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -31 207 -20 -27 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 210 -1 -29 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 206 -1 -27 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -28 203 -1 -28 204 -1 minecraft:mossy_cobblestone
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
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -9 -39 207 -7 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -9 -39 208 -7 minecraft:podzol
execute if score #zs room matches 2 positioned -23 201 -2 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -36 201 -17 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -25 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -22 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -25 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -29 201 -6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -29 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -29 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -39 209 -8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -39 209 -5 minecraft:short_grass keep
return 3
