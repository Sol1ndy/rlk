# 구역 건설 (root5_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -5 200 -15 -3 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -5 200 11 -2 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 7 -12 200 8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -15 200 -14 -13 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -11 200 15 -7 200 16 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -20 207 -20 -20 209 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -20 207 -7 -20 207 -4 minecraft:tuff
execute if score #zs room matches 3 run fill -20 202 -7 -20 202 -2 minecraft:granite
execute if score #zs room matches 3 run fill -20 208 -9 -20 209 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -2 -20 210 -2 minecraft:andesite
execute if score #zs room matches 3 run fill -20 203 -6 -20 203 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 207 -4 -1 207 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -1 206 -9 -1 207 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 -13 -1 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -9 -1 210 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -8 210 -20 -6 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -20 -17 203 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -7 204 -20 -4 205 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -5 208 -20 -4 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -16 207 -20 -15 209 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 17 -20 210 18 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 6 -20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 12 -20 208 17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 210 11 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 202 0 -20 202 3 minecraft:andesite
execute if score #zs room matches 4 run fill -1 207 2 -1 207 3 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 2 -1 204 3 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 202 13 -1 204 17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 205 13 -1 208 14 minecraft:granite
execute if score #zs room matches 4 run fill -1 205 7 -1 208 10 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -15 201 19 -13 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 203 19 -4 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -16 202 19 -11 204 19 minecraft:andesite
execute if score #zs room matches 4 run fill -19 208 19 -16 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 210 19 -7 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -12 -16 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -19 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -11 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -12 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -2 -16 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -2 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -1 -17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 0 -18 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 1 -19 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -7 -18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -17 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -5 -16 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -4 -18 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -4 -18 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 0 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 0 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 6 -17 206 8 minecraft:andesite
execute if score #zs room matches 4 run fill -18 207 6 -17 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -17 -9 206 -16 minecraft:stone
execute if score #zs room matches 4 run fill -10 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 5 -17 206 5 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 5 -17 207 5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 6 -19 206 8 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 6 -19 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -19 207 0 minecraft:andesite
execute if score #zs room matches 4 run fill -19 208 0 -19 208 0 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 -4 -19 208 -1 minecraft:podzol
execute if score #zs room matches 4 positioned -17 202 -8 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned -3 201 -11 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned -12 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -17 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -11 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -6 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -17 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -17 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -19 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -2 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -13 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -8 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -8 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -3 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -3 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -15 201 -12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -17 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -6 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -19 209 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 -1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 0 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 5 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 208 6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 208 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -17 209 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -17 209 -15 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -17 208 6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 208 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 208 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -9 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 208 -16 minecraft:azalea_leaves[persistent=true] keep
return 5
