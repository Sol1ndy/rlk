# 구역 건설 (normal19_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -10 -12 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -18 200 -15 -16 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 200 -19 -12 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -10 200 -17 -8 200 -15 minecraft:gravel
execute if score #zs room matches 2 run fill -20 203 -18 -20 203 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -3 -20 210 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -7 -20 203 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 207 -20 -20 208 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 207 -17 -20 210 -12 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -6 -20 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -5 -1 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -12 -1 208 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 -6 -1 204 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -17 -1 208 -12 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -18 210 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 209 -20 -13 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -12 203 -20 -11 203 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 210 -20 -7 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 204 -20 -2 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -12 209 -1 -7 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -9 209 -1 -4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -1 -8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 209 -1 -15 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 202 -1 -7 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -8 201 -19 -2 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -17 -2 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -2 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -10 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -9 -4 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -8 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -9 -2 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -9 -2 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -8 -3 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -8 -3 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -7 -4 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -7 -4 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -3 -2 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -8 -2 202 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -2 203 -8 -2 203 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -7 -3 202 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 -7 -3 203 -7 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 -17 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -11 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -3 203 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -15 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -3 202 -2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -16 201 -13 run function rlk:room/prop/p_grass
return 3
