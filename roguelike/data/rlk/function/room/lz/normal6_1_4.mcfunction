# 구역 건설 (normal6_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -10 -4 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 200 -7 -14 200 -5 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 207 -5 -20 209 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -4 -20 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -13 -20 207 -12 minecraft:calcite
execute if score #zs room matches 2 run fill -20 205 -16 -20 206 -12 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -14 -20 207 -9 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -1 208 -14 -1 210 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -5 -1 204 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -17 203 -20 -17 204 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -3 209 -20 -1 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 -20 -4 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 202 -20 -9 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -20 -17 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 209 -1 -13 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 210 -1 -9 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 206 -1 -12 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 209 -1 -2 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 210 -1 -6 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -15 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -19 -17 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -19 -17 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -19 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -11 202 -19 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -16 -16 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -16 -16 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -16 -12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 -16 -12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -19 -12 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -16 203 -19 -12 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -17 -15 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -16 203 -17 -15 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -17 -12 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -12 203 -17 -12 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -16 -15 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -15 203 -16 -15 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -14 -18 206 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 207 -14 -18 207 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -12 -18 206 -12 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -19 207 -12 -18 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -16 -13 207 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 208 -16 -13 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -13 207 -17 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -14 208 -17 -13 208 -17 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -15 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -13 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -7 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 203 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -3 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -19 208 -14 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -19 208 -12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 208 -14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 208 -13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 208 -12 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -14 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 209 -16 minecraft:short_grass keep
return 3
