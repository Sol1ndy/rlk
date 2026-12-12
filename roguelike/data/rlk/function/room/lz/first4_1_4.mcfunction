# 구역 건설 (first4_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 11 -14 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 1 -20 210 6 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 11 -20 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 13 -20 206 17 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 15 -20 201 15 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 10 -20 210 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 2 -20 203 5 minecraft:calcite
execute if score #zs room matches 2 run fill -1 207 11 -1 210 12 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 12 -1 206 15 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 2 -1 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 203 0 -6 203 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 204 0 -9 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 210 0 -3 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 210 0 -10 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 202 0 -1 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 201 0 -2 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 201 19 -6 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -16 210 19 -14 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 202 19 -16 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -12 201 1 -8 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 2 -7 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 3 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -9 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -13 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 1 -13 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 2 -10 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 2 -10 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -13 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -13 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -9 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 3 -9 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -13 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 4 -13 202 4 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -13 201 15 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -5 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 202 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -16 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -16 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -13 201 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -5 201 13 run function rlk:room/prop/i_grass
return 3
