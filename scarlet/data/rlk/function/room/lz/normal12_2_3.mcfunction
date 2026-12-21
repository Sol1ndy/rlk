# 구역 건설 (normal12_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -15 -4 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -16 200 -5 -12 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -12 200 -14 -9 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 207 -7 -20 209 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -11 -20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -15 -20 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 -18 -20 210 -18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -6 -20 205 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -9 -1 202 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -1 208 -20 -1 208 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 202 -8 -1 203 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -11 210 -20 -10 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 209 -20 -13 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 208 -20 -12 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 201 -1 -16 201 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -13 209 -1 -12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 210 -1 -7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 201 -1 -10 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -16 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -18 -15 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -15 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -11 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -19 -11 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -18 -11 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -18 -11 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 -17 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 186 -20 -1 199 -16 minecraft:stone
execute if score #zs room matches 3 run fill -7 186 -19 -2 186 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -7 187 -19 -2 188 -17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -7 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -2 201 -14 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned -16 201 -13 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 3 positioned -6 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -13 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -4 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -10 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -18 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -4 201 -10 run function rlk:room/prop/p_oak
execute if score #zs room matches 4 positioned -5 201 -10 run function rlk:room/prop/p_litter
return 4
