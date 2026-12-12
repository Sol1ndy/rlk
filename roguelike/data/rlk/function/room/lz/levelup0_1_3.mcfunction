# 구역 건설 (levelup0_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 201 -14 -20 204 -11 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 -15 -20 210 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 209 -18 -20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 203 -20 -10 203 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -9 208 -20 -6 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 202 -20 -12 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -18 208 -20 -13 208 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -17 210 -20 -12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 202 -1 -11 203 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -6 203 -1 -4 206 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -16 203 -1 -12 205 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 203 -1 -15 206 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -6 19 210 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 203 -5 19 204 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 210 -19 19 210 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 206 -5 19 209 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 -20 3 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 9 208 -20 13 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 204 -20 13 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 9 205 -20 12 205 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 9 206 -1 10 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 209 -1 9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 205 -1 18 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 6 207 -1 11 207 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 210 -1 7 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -15 201 -19 -14 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -19 -5 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -19 13 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 7 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -18 12 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -17 -15 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -17 -4 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -16 11 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 10 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -13 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -11 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -4 -11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -3 4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -2 -9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -19 -7 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -19 -7 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 12 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 12 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 11 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -18 11 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -17 -7 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -17 -7 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -16 10 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -16 10 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -4 -10 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -4 -10 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -3 3 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -3 3 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -6 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -2 -6 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -2 2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -2 2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -5 -6 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 -5 -6 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -4 -7 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -4 -7 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -4 -5 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -5 203 -4 -5 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -3 2 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 -3 2 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 1 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -1 203 -2 1 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -19 206 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -19 207 -6 -19 207 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 206 -4 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 -4 -19 207 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -16 -13 207 -16 minecraft:andesite
execute if score #zs room matches 4 run fill -14 208 -16 -13 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -17 -13 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill -14 208 -17 -13 208 -17 minecraft:podzol
execute if score #zs room matches 4 positioned -19 201 -13 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned -17 201 -7 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned -10 202 -6 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned 13 201 -6 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned 14 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 12 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 -3 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 13 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -4 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 6 201 -2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -18 201 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 11 203 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 6 202 -17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 16 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -5 203 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -11 201 -7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 10 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -9 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -9 203 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -1 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 14 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -19 208 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 208 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -14 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -14 209 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -13 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -13 209 -16 minecraft:short_grass keep
return 5
