# 구역 건설 (normal4_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 2 -30 200 5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -34 200 10 -31 200 13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -30 200 11 -27 200 13 minecraft:gravel
execute if score #zs room matches 2 run fill -40 202 13 -40 205 18 minecraft:tuff
execute if score #zs room matches 2 run fill -40 208 11 -40 210 11 minecraft:andesite
execute if score #zs room matches 2 run fill -40 207 6 -40 209 8 minecraft:tuff
execute if score #zs room matches 2 run fill -40 207 3 -40 207 8 minecraft:andesite
execute if score #zs room matches 2 run fill -21 202 3 -21 204 6 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 0 -21 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 207 14 -21 209 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 7 -21 202 8 minecraft:andesite
execute if score #zs room matches 2 run fill -29 210 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 210 0 -35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 209 0 -32 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 205 0 -24 208 0 minecraft:granite
execute if score #zs room matches 2 run fill -25 210 0 -23 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 204 19 -25 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -39 202 19 -35 204 19 minecraft:tuff
execute if score #zs room matches 2 run fill -22 210 19 -21 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -38 209 19 -38 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -27 201 1 -27 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 2 positioned -31 201 18 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -34 201 5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -35 201 1 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -32 201 3 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -35 201 15 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -32 201 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -24 201 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -39 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -31 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -36 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -28 201 11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -23 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -31 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -38 201 11 run function rlk:room/prop/p_wildflower
return 3
