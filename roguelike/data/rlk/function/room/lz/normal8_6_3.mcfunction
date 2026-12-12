# 구역 건설 (normal8_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 28 -26 200 30 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 200 33 -31 200 35 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -34 200 33 -33 200 34 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 205 33 -40 205 36 minecraft:andesite
execute if score #zs room matches 2 run fill -40 201 36 -40 201 36 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 24 -40 210 24 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 27 -40 205 30 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 33 -21 210 34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 207 22 -21 207 25 minecraft:granite
execute if score #zs room matches 2 run fill -38 202 20 -35 202 20 minecraft:andesite
execute if score #zs room matches 2 run fill -39 210 20 -39 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill -30 202 20 -28 204 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -35 203 20 -32 203 20 minecraft:tuff
execute if score #zs room matches 2 run fill -39 207 39 -36 207 39 minecraft:granite
execute if score #zs room matches 2 run fill -37 201 39 -32 202 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -25 207 39 -22 209 39 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -39 201 21 -36 201 21 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 21 -29 201 21 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 22 -37 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 22 -28 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 23 -38 201 30 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 25 -37 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 25 -30 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 26 -35 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 21 -31 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill -35 202 21 -31 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 22 -36 201 22 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 22 -36 202 22 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 22 -30 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 22 -30 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 25 -35 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 25 -35 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 38 -31 205 38 minecraft:stone
execute if score #zs room matches 2 run fill -36 206 38 -31 206 38 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 23 -36 207 23 minecraft:andesite
execute if score #zs room matches 2 run fill -36 208 23 -36 208 23 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 23 -37 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -37 208 23 -37 208 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 24 -36 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -36 208 24 -36 208 24 minecraft:podzol
execute if score #zs room matches 2 positioned -36 202 21 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -26 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -35 201 35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -26 201 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -30 203 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -25 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -31 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -27 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -37 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -35 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -34 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -33 207 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -31 207 38 minecraft:azalea_leaves[persistent=true] keep
return 3
