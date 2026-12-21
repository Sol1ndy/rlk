# 구역 건설 (normal1_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -7 200 -20 -4 200 -17 minecraft:gravel
execute if score #zs room matches 3 run fill -8 200 -30 -4 200 -28 minecraft:gravel
execute if score #zs room matches 3 run fill -7 200 -9 -5 200 -6 minecraft:gravel
execute if score #zs room matches 3 run fill -20 203 -36 -20 203 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 209 -24 -20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 208 -36 -20 209 -34 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 208 -24 -20 208 -22 minecraft:andesite
execute if score #zs room matches 3 run fill -1 201 -35 -1 202 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 201 -35 -1 202 -34 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 -29 -1 210 -24 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 208 -28 -1 210 -27 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 -23 -1 201 -22 minecraft:moss_block
execute if score #zs room matches 3 run fill -7 201 -40 -6 201 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -6 205 -40 -1 205 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -13 -20 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -11 -20 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -11 -20 201 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 207 -1 -20 209 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 -12 -20 209 -12 minecraft:tuff
execute if score #zs room matches 3 run fill -20 205 -19 -20 208 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 207 -9 -1 209 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 204 -15 -1 204 -10 minecraft:andesite
execute if score #zs room matches 3 run fill -1 206 -9 -1 209 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 205 -6 -1 207 -6 minecraft:andesite
execute if score #zs room matches 3 run fill -1 201 -18 -1 202 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 -17 -1 201 -15 minecraft:andesite
execute if score #zs room matches 3 run fill -16 202 -1 -12 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -12 210 -1 -7 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -12 201 -1 -8 201 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -7 201 -1 -4 202 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 202 -1 -2 204 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -12 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -33 -12 201 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -33 -10 201 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -32 -13 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -28 -10 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -11 -11 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -10 -9 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -9 -12 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -9 -9 201 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -8 -8 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -5 -9 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -4 -10 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -3 -11 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -33 -11 201 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -33 -11 202 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -32 -12 201 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -12 202 -32 -12 202 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -31 -10 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill -10 202 -31 -10 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -9 -10 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -9 -10 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -7 -11 201 -7 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -7 -11 202 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -12 -8 206 -11 minecraft:stone
execute if score #zs room matches 4 run fill -9 207 -12 -8 207 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -7 -9 207 -6 minecraft:andesite
execute if score #zs room matches 4 run fill -10 208 -7 -9 208 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -6 -11 207 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -11 208 -6 -11 208 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -5 -10 207 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -10 208 -5 -10 208 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -30 -11 207 -29 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -30 -11 208 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -8 186 -40 -1 199 -33 minecraft:stone
execute if score #zs room matches 4 run fill -20 186 -9 -14 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -7 186 -39 -2 186 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -7 187 -39 -2 188 -34 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 189 -39 -2 201 -34 minecraft:air
execute if score #zs room matches 6 run fill -19 186 -8 -15 186 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -19 187 -8 -15 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -19 189 -8 -15 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -16 201 -14 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -9 201 -34 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -13 201 -36 run function rlk:room/prop/p_crates
execute if score #zs room matches 6 positioned -17 201 -23 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned -7 201 -26 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned -4 201 -28 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -15 201 -26 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -15 201 -11 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -19 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -2 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -6 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -3 201 -20 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -9 202 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -13 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -19 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -17 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -3 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -17 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -12 202 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -7 201 -27 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -15 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -6 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -3 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -10 202 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -2 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 run setblock -12 209 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -11 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 209 -6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -11 209 -5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -10 209 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 208 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 209 -6 minecraft:azalea_leaves[persistent=true] keep
return 7
