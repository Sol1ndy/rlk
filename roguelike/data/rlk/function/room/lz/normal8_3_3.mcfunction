# 구역 건설 (normal8_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -9 200 10 -8 200 12 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -27 200 3 -23 200 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 200 11 -5 200 14 minecraft:gravel
execute if score #zs room matches 4 run fill -18 200 12 -17 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -35 200 12 -32 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -11 200 8 -8 200 10 minecraft:gravel
execute if score #zs room matches 4 run fill -40 210 6 -40 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 6 -40 207 10 minecraft:tuff
execute if score #zs room matches 4 run fill -40 204 10 -40 206 13 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 210 10 -40 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 208 1 -40 209 6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -24 207 0 -23 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -29 207 0 -27 209 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 204 0 -33 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 210 0 -33 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -34 201 0 -34 201 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -35 210 19 -33 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 207 19 -21 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 206 19 -40 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 0 -1 210 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 10 -1 210 14 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 201 12 -1 201 15 minecraft:andesite
execute if score #zs room matches 4 run fill -1 205 1 -1 207 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 201 0 -12 204 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -8 208 0 -3 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 0 -15 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 201 0 -17 201 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 208 0 -10 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 22 -20 204 27 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 203 21 -20 206 21 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 29 -20 210 34 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 23 -20 210 26 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 27 -20 205 31 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 25 -1 209 25 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 25 -1 201 27 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 25 -1 210 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 37 -1 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 205 39 -14 205 39 minecraft:andesite
execute if score #zs room matches 4 run fill -12 201 39 -12 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -13 201 39 -11 203 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 209 39 -10 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 5 run fill -39 201 1 -33 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 1 -13 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 1 -6 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 2 -31 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 3 -33 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 4 -31 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 5 -35 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 5 -8 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 6 -36 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 8 -26 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 9 -36 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 9 -26 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 10 -27 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 16 -12 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 17 -10 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 18 -13 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 18 -9 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 19 -10 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 20 -8 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 22 -14 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 23 -15 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 23 -13 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 24 -14 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 26 -11 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 30 -9 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 1 -8 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 1 -8 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 4 -32 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 4 -32 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 5 -33 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 5 -33 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 6 -35 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 6 -35 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 8 -31 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 8 -31 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 9 -35 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 9 -35 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 9 -29 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 9 -29 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 18 -12 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 18 -12 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 19 -11 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 19 -11 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 20 -10 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 20 -10 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 22 -13 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 22 -13 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 23 -14 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 23 -14 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 25 -11 202 25 minecraft:andesite
execute if score #zs room matches 5 run fill -11 203 25 -11 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 23 -11 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 23 -11 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 23 -10 203 25 minecraft:andesite
execute if score #zs room matches 5 run fill -10 204 23 -10 204 25 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 23 -5 203 25 minecraft:andesite
execute if score #zs room matches 5 run fill -6 204 23 -5 204 25 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -5 203 29 minecraft:andesite
execute if score #zs room matches 5 run fill -6 204 28 -5 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 23 -7 203 29 minecraft:stone
execute if score #zs room matches 5 run fill -9 204 23 -7 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 26 -10 203 29 minecraft:stone
execute if score #zs room matches 5 run fill -10 204 26 -10 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 26 -5 203 27 minecraft:stone
execute if score #zs room matches 5 run fill -6 204 26 -5 204 27 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 7 -35 207 7 minecraft:andesite
execute if score #zs room matches 5 run fill -36 208 7 -35 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 28 -2 207 28 minecraft:andesite
execute if score #zs room matches 5 run fill -2 208 28 -2 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 3 -37 207 8 minecraft:stone
execute if score #zs room matches 5 run fill -39 208 3 -37 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 8 -35 207 8 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 8 -35 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 26 -2 207 27 minecraft:stone
execute if score #zs room matches 5 run fill -2 208 26 -2 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -19 186 0 -15 199 12 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 12 -35 199 16 minecraft:stone
execute if score #zs room matches 7 run fill -33 186 12 -27 199 16 minecraft:stone
execute if score #zs room matches 7 run fill -25 186 12 -20 199 16 minecraft:stone
execute if score #zs room matches 7 run fill -19 186 14 -15 199 20 minecraft:stone
execute if score #zs room matches 8 run fill -18 186 1 -16 186 11 minecraft:dirt
execute if score #zs room matches 8 run fill -18 187 1 -16 188 11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -18 189 1 -16 201 11 minecraft:air
execute if score #zs room matches 8 run fill -39 186 13 -36 186 15 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 13 -36 188 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 13 -36 201 15 minecraft:air
execute if score #zs room matches 9 run fill -32 186 13 -28 186 15 minecraft:dirt
execute if score #zs room matches 9 run fill -32 187 13 -28 188 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -32 189 13 -28 201 15 minecraft:air
execute if score #zs room matches 9 run fill -24 186 13 -21 186 15 minecraft:dirt
execute if score #zs room matches 9 run fill -24 187 13 -21 188 15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -24 189 13 -21 201 15 minecraft:air
execute if score #zs room matches 9 run fill -18 186 15 -16 186 19 minecraft:dirt
execute if score #zs room matches 9 run fill -18 187 15 -16 188 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -18 189 15 -16 201 19 minecraft:air
execute if score #zs room matches 9 positioned -30 201 4 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned -30 202 10 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -12 203 3 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned -6 201 16 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned -10 205 27 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -6 205 28 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -15 201 37 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -25 201 11 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -8 201 30 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 9 positioned -21 201 1 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 9 positioned -14 202 31 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned -22 201 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -34 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -12 203 21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -5 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -23 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -25 201 13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -12 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -3 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -17 201 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -16 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -15 201 29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -30 202 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -2 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -6 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -20 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -12 202 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -15 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -27 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -7 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -9 201 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -18 201 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -5 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -39 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 4 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -36 209 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 28 minecraft:short_grass keep
return 10
