# 구역 건설 (first9_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 10 -23 200 13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -36 200 7 -34 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -34 200 7 -31 200 9 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 3 -40 210 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 209 16 -40 210 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 11 -40 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 8 -40 209 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 8 -40 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 1 -40 209 1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 210 5 -21 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 13 -21 210 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 210 7 -21 210 7 minecraft:andesite
execute if score #zs room matches 2 run fill -21 209 8 -21 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 8 -21 206 9 minecraft:tuff
execute if score #zs room matches 2 run fill -30 209 0 -29 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 0 -34 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 204 0 -35 207 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -37 210 19 -33 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -38 208 19 -37 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -30 201 19 -26 201 19 minecraft:granite
execute if score #zs room matches 2 run fill -26 209 19 -25 210 19 minecraft:granite
execute if score #zs room matches 2 run fill -30 201 19 -28 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 204 19 -30 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 17 -34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -26 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 18 -33 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 16 -28 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 16 -28 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 17 -33 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 17 -33 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 17 -27 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 17 -27 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 9 -36 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 10 -37 186 18 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 10 -37 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 positioned -36 201 4 run function rlk:room/prop/p_lantern
execute if score #zs room matches 3 positioned -32 203 16 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned -29 201 5 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 3 positioned -36 201 14 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned -22 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -26 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned -29 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -30 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -35 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -31 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -32 201 12 run function rlk:room/prop/p_grass
return 4
