# 구역 건설 (normal4_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -13 -4 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -7 200 -10 -6 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 206 -3 -20 208 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -20 206 -18 -20 209 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -2 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -16 -20 206 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -2 -1 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 -15 -1 205 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -8 -1 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -18 -1 203 -18 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 208 -12 -1 209 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 207 -20 -10 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 210 -20 -15 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 204 -20 -15 207 -20 minecraft:granite
execute if score #zs room matches 2 run fill -10 202 -1 -7 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 203 -1 -9 205 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -19 203 -1 -19 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -6 205 -1 -5 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -6 202 -2 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -7 201 -19 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -16 201 -19 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -12 201 -4 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned -6 202 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -11 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 -15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -15 201 -19 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -13 201 -17 run function rlk:room/prop/p_oak
return 3
