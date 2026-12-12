# 구역 건설 (normal10_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -32 -7 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 207 -29 -20 210 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -27 -20 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 -37 -20 206 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 -23 -1 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -31 -1 201 -29 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 -22 -1 206 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -29 -1 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -29 -1 203 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -37 -1 208 -33 minecraft:andesite
execute if score #zs room matches 2 run fill -15 203 -40 -10 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 209 -40 -5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 207 -40 -5 208 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 209 -21 -3 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 202 -21 -20 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 205 -21 -15 207 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 209 -21 -13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 210 -21 -7 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -10 201 -25 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -6 201 -24 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -16 201 -37 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -3 201 -23 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -16 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 201 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -17 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 204 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -28 run function rlk:room/prop/p_grass
return 3
