# 구역 건설 (first4_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 6 -30 200 7 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 3 -40 210 6 minecraft:andesite
execute if score #zs room matches 2 run fill -40 205 14 -40 208 17 minecraft:granite
execute if score #zs room matches 2 run fill -40 207 2 -40 210 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 205 10 -40 205 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 10 -40 206 15 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 0 -21 202 3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 203 9 -21 204 10 minecraft:andesite
execute if score #zs room matches 2 run fill -21 206 7 -21 206 11 minecraft:andesite
execute if score #zs room matches 2 run fill -21 207 10 -21 209 12 minecraft:andesite
execute if score #zs room matches 2 run fill -21 210 2 -21 210 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -29 201 0 -24 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 202 0 -29 205 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -25 205 0 -25 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 209 0 -26 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -35 209 19 -32 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -34 210 19 -32 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -28 209 19 -23 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 206 19 -28 206 19 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -25 202 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -36 201 3 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned -33 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -31 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -23 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -36 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -28 202 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -37 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -35 201 3 run function rlk:room/prop/p_dandelion
return 3
