# 구역 건설 (normal5_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -16 -17 200 -15 minecraft:gravel
execute if score #zs room matches 2 run fill -10 200 -12 -7 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill -10 200 -16 -6 200 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 200 -13 -11 200 -10 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 209 -17 -20 210 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 -16 -20 210 -16 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 -17 -20 210 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -11 -20 201 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -16 -20 210 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -18 -20 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 201 -14 -1 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 203 -12 -1 203 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -6 -1 208 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -7 -1 203 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -15 -1 210 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -15 210 -20 -14 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 201 -20 -3 202 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 208 -20 -13 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -1 -7 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -6 201 -1 -1 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -13 201 -1 -12 203 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -7 204 -1 -4 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -9 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -19 203 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -8 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -5 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -19 209 -7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -19 209 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -15 201 -14 run function rlk:room/prop/i_sakura_big
return 3
