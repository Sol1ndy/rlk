# 구역 건설 (normal21_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -35 200 -13 -32 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 200 -13 -34 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 -18 -40 208 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 207 -17 -40 207 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 206 -9 -40 207 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 -14 -40 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -1 -21 201 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -21 207 -8 -21 209 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -8 -21 205 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 -15 -21 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 210 -15 -21 210 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -29 209 -20 -26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 209 -20 -22 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 204 -20 -23 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 204 -20 -24 204 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -24 204 -1 -21 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -25 205 -1 -24 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -31 210 -1 -31 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 201 -10 -37 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -6 -37 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -4 -39 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -4 -39 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -20 -31 199 -16 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -19 -32 186 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 -19 -32 188 -17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -19 -32 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -37 201 -3 run function rlk:room/prop/p_boulder
execute if score #zs room matches 3 positioned -37 201 -16 run function rlk:room/prop/p_boulder
execute if score #zs room matches 3 positioned -33 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -34 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -23 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned -33 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -39 202 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -24 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 run setblock -39 209 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -39 209 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -39 209 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 positioned -26 201 -17 run function rlk:room/prop/p_oak
return 4
