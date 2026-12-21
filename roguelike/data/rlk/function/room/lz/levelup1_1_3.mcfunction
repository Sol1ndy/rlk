# 구역 건설 (levelup1_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -10 200 6 -9 200 9 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -3 200 10 -2 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -16 200 6 -12 200 7 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 207 1 -20 207 6 minecraft:andesite
execute if score #zs room matches 3 run fill -20 204 6 -20 207 7 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 203 8 -20 205 12 minecraft:granite
execute if score #zs room matches 3 run fill -20 206 7 -20 209 12 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 210 0 -12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 208 0 -13 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -14 205 0 -10 208 0 minecraft:tuff
execute if score #zs room matches 3 run fill -8 206 0 -4 209 0 minecraft:andesite
execute if score #zs room matches 3 run fill -15 202 0 -12 203 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -16 203 0 -13 205 0 minecraft:andesite
execute if score #zs room matches 3 run fill -16 202 19 -16 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -4 207 19 -1 209 19 minecraft:andesite
execute if score #zs room matches 3 run fill -7 209 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 202 8 19 204 13 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 204 4 19 207 9 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 12 19 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 203 0 10 204 0 minecraft:granite
execute if score #zs room matches 4 run fill 15 206 0 19 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 11 205 0 15 207 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 210 0 17 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 208 0 15 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 17 209 0 18 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 210 19 5 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 209 19 16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 205 19 17 208 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -12 201 1 -6 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 1 6 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 2 -11 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 2 -5 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 2 0 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 2 7 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 3 -12 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 3 -5 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 3 -1 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 3 8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 4 -13 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 4 -4 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 5 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 5 4 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 5 6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -5 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 6 5 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 8 -15 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 9 -17 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 9 -6 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 10 -18 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 10 -15 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 11 -19 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 14 -8 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 15 -8 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -19 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 16 -9 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 18 -18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 2 -8 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 2 -8 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 2 5 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 2 5 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 3 -11 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 3 -11 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 3 -7 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 3 -7 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 3 0 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 0 202 3 0 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 3 6 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 3 6 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 4 -12 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 4 -12 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 4 -6 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 4 -6 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 10 -16 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 10 -16 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 11 -18 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 11 -18 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 13 -19 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 13 -19 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 13 -16 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 13 -16 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 14 -15 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 14 -15 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 15 -9 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 15 -9 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 16 -17 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 16 -17 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 16 -10 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 16 -10 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 17 -16 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 17 -16 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 17 -12 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 17 -12 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 18 -13 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 18 -13 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 18 -11 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 18 -11 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -17 202 15 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 13 -17 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 14 -16 202 16 minecraft:dirt
execute if score #zs room matches 4 run fill -16 203 14 -16 203 16 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 15 -15 202 17 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 15 -15 203 17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 16 -12 202 16 minecraft:dirt
execute if score #zs room matches 4 run fill -14 203 16 -12 203 16 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 17 -13 202 17 minecraft:dirt
execute if score #zs room matches 4 run fill -14 203 17 -13 203 17 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 18 2 205 18 minecraft:andesite
execute if score #zs room matches 4 run fill 0 206 18 2 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 3 -10 207 3 minecraft:andesite
execute if score #zs room matches 4 run fill -10 208 3 -10 208 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 3 -9 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 3 -9 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 4 -10 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 4 -10 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 11 -16 207 12 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 11 -16 208 12 minecraft:podzol
execute if score #zs room matches 4 positioned -17 201 1 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned 11 201 5 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 4 positioned -19 201 4 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned -1 201 15 run function rlk:room/prop/p_lantern
execute if score #zs room matches 4 positioned -13 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 202 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 14 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 2 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -3 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 203 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 4 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 2 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -8 201 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 1 203 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 1 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -2 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 run setblock -16 209 12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 209 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -9 209 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -9 209 4 minecraft:short_grass keep
return 5
