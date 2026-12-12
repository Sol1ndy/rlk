# 구역 건설 (boss1_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 11 -10 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 5 -20 210 5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 1 -20 210 1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 10 -20 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 17 -1 210 17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 201 3 -1 210 3 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 203 5 -1 206 10 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 12 -1 204 16 minecraft:andesite
execute if score #zs room matches 2 run fill -6 208 0 -2 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -17 210 0 -14 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 209 0 -3 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill -13 210 0 -11 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 208 0 -17 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill -19 203 0 -17 206 0 minecraft:tuff
execute if score #zs room matches 2 run fill -8 204 19 -5 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill -10 204 19 -8 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill -6 210 19 -3 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 204 19 -13 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 201 19 -13 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 7 -16 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 9 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 208 14 -16 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 13 -16 207 13 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -17 208 13 -16 208 13 minecraft:podzol
execute if score #zs room matches 2 positioned -4 201 6 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -9 201 18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -13 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -16 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -4 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -19 202 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -11 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -16 209 13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 209 14 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -5 201 12 run function rlk:room/prop/i_sakura_big
return 3
