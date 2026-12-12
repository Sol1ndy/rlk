# 구역 건설 (levelup4_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -12 200 -11 -8 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 1 200 -12 4 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -8 200 -13 -4 200 -11 minecraft:gravel
execute if score #zs room matches 3 run fill -20 205 -1 -20 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 202 -11 -20 204 -9 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 -11 -20 209 -9 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -17 -20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 204 -20 -4 204 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -16 209 -20 -15 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 210 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 201 -20 -3 202 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -12 210 -1 -10 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -15 210 -1 -12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 206 -1 -12 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 208 -4 19 209 -4 minecraft:tuff
execute if score #zs room matches 3 run fill 19 207 -12 19 209 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 206 -10 19 206 -8 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 208 -16 19 210 -14 minecraft:tuff
execute if score #zs room matches 3 run fill 19 204 -6 19 207 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -20 19 210 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 0 208 -20 2 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 10 203 -20 10 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 8 210 -20 12 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 11 207 -20 11 207 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 3 201 -1 5 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 0 205 -1 5 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 9 201 -1 13 201 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 3 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 204 -1 16 205 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 14 205 -1 19 205 -1 minecraft:granite
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -18 -19 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -17 -8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -6 11 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -5 11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -4 -4 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -3 -5 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -3 10 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -19 -13 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -19 -13 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -16 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -18 -16 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -17 -17 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -17 -17 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -17 -9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -17 -9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -16 -18 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -16 -12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -16 -12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -15 -19 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -14 -16 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -14 -16 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -5 10 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -5 10 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -4 10 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -4 10 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -3 9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -3 9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -2 -3 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -2 -3 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -2 8 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -2 8 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -18 -13 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 -18 -13 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -17 -16 202 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -16 203 -17 -16 203 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -17 -12 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -12 203 -17 -12 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -17 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -16 -17 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -15 202 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 -16 -15 203 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -15 -18 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -15 -18 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -14 -19 202 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -14 -19 203 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -4 8 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 5 203 -4 8 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -3 4 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 -3 4 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 11 206 -16 minecraft:andesite
execute if score #zs room matches 4 run fill 10 207 -17 11 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 207 -19 minecraft:andesite
execute if score #zs room matches 4 run fill -9 208 -19 -7 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 5 207 -19 minecraft:andesite
execute if score #zs room matches 4 run fill 3 208 -19 5 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -19 -10 207 -18 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -19 -10 208 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 2 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 2 208 -19 2 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 7 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 6 208 -19 7 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -7 207 -18 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 -18 -7 208 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 5 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -18 5 208 -17 minecraft:podzol
execute if score #zs room matches 4 positioned -10 201 -2 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 4 positioned 9 202 -6 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned 5 201 -12 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned -4 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -13 201 -5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -4 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -7 201 -5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -1 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 13 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 11 202 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 18 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 18 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -10 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -19 201 -3 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 11 201 -12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 13 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 7 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 run setblock -12 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -12 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -7 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -7 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 7 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 208 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned 14 201 -4 run function rlk:room/prop/p_oak
return 5
