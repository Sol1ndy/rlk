# 구역 건설 (root0_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -12 200 -13 -8 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -15 200 -4 -14 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 6 200 -14 10 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -7 200 -19 -3 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 208 -15 -20 209 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -18 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -19 minecraft:granite
execute if score #zs room matches 3 run fill -20 210 -16 -20 210 -11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 207 -17 -20 209 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 208 -14 -20 208 -10 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 210 -20 -3 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 210 -20 -18 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 205 -20 -9 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -8 207 -20 -6 208 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -20 -19 202 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -16 201 -20 -12 204 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -1 -20 209 -1 minecraft:granite
execute if score #zs room matches 4 run fill -20 209 -1 -19 210 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -15 210 -1 -10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 210 -1 -17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 208 -1 -11 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 19 207 -14 19 207 -9 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 -13 19 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -19 19 203 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 210 -20 12 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 6 205 -20 9 207 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 201 -20 14 202 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 208 -20 1 209 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 13 205 -20 14 205 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 4 203 -1 9 206 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 209 -1 10 210 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 -1 3 208 -1 minecraft:granite
execute if score #zs room matches 4 run fill 14 207 -1 16 207 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 17 207 -1 17 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 5 206 -1 5 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 4 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -19 16 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -16 15 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -14 14 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -13 18 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -12 15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -4 4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -3 -6 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -3 2 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -2 -12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -19 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -19 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -4 -12 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -4 -12 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 2 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 2 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -3 -8 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -3 -8 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -3 1 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -3 1 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -2 4 207 -2 minecraft:andesite
execute if score #zs room matches 4 run fill 3 208 -2 4 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -17 4 207 -16 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -17 4 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 2 207 -2 minecraft:stone
execute if score #zs room matches 4 run fill -1 208 -2 2 208 -2 minecraft:podzol
execute if score #zs room matches 4 positioned 11 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned 0 201 -15 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned 0 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 3 201 -9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -15 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -14 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -6 202 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -14 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -15 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 12 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 6 202 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 8 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 7 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -13 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -14 201 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -13 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -1 209 -2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -10 201 -16 run function rlk:room/prop/p_oak_big
return 5
