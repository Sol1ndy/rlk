# 구역 건설 (levelup5_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -8 200 15 -5 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 200 13 -11 200 15 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -19 200 -12 -15 200 -9 minecraft:gravel
execute if score #zs room matches 3 run fill -14 200 14 -13 200 17 minecraft:moss_block
execute if score #zs room matches 3 run fill -13 200 -15 -12 200 -12 minecraft:moss_block
execute if score #zs room matches 3 run fill -12 200 4 -10 200 5 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -10 200 16 -6 200 18 minecraft:gravel
execute if score #zs room matches 3 run fill -20 210 -12 -20 210 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 209 -9 -20 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -6 -20 210 -6 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -13 -20 210 -8 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 201 -9 -20 201 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 207 -10 -20 209 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -12 -1 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 204 -16 -1 204 -12 minecraft:andesite
execute if score #zs room matches 4 run fill -1 206 -19 -1 208 -17 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 -1 -1 201 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -12 -1 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 209 -20 -14 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -9 207 -20 -6 208 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 204 -20 -3 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 201 -20 -6 203 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 8 -20 204 9 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 0 -20 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 204 1 -20 206 6 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 6 -20 203 10 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 16 -20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 3 -20 210 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 208 16 -1 208 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 4 -1 201 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 11 -1 210 12 minecraft:andesite
execute if score #zs room matches 4 run fill -9 209 19 -8 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 202 19 -17 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 209 19 -10 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 201 19 -11 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -13 204 19 -10 206 19 minecraft:andesite
execute if score #zs room matches 4 run fill -3 204 19 -2 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 -19 -2 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -18 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -15 -8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -14 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -12 -3 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 1 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 9 -2 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 10 -3 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 14 -3 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -18 -2 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -18 -2 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -14 -2 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -14 -2 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 3 -4 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 3 -4 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 8 -2 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 8 -2 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -3 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 9 -3 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 3 -2 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -3 203 3 -2 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 -4 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 203 5 -4 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -3 -19 205 -1 minecraft:stone
execute if score #zs room matches 4 run fill -19 206 -3 -19 206 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 2 -16 205 3 minecraft:stone
execute if score #zs room matches 4 run fill -17 206 2 -16 206 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -17 -8 207 -16 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 -17 -8 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 9 -19 207 14 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 9 -19 208 14 minecraft:podzol
execute if score #zs room matches 4 positioned -14 201 -16 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned -4 202 16 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned -8 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned -17 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -3 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -14 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -10 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -3 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 201 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -5 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -17 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -3 202 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -16 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -11 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -9 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -5 203 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -14 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -19 207 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 207 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 207 -1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 11 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 14 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -16 207 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 207 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -16 minecraft:azalea_leaves[persistent=true] keep
return 5
