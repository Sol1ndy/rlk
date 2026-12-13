# 구역 건설 (normal19_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 -11 -36 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -31 200 -15 -30 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -36 200 -15 -32 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 -17 -40 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -10 -40 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 208 -13 -40 210 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 -18 -40 206 -18 minecraft:calcite
execute if score #zs room matches 2 run fill -40 201 -7 -40 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -40 207 -16 -40 210 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -21 208 -19 -21 210 -15 minecraft:calcite
execute if score #zs room matches 2 run fill -21 201 -20 -21 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 210 -6 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 204 -10 -21 206 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -21 208 -20 -21 208 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -15 -21 210 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -37 207 -20 -32 207 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -32 205 -20 -27 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -23 209 -20 -23 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -25 206 -20 -23 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -39 201 -20 -39 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -31 205 -1 -26 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -1 -35 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -29 210 -1 -25 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -32 201 -5 -27 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 -4 -31 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -4 -22 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -3 -31 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -3 -22 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -2 -26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -4 -27 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -4 -27 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -3 -26 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -3 -26 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -2 -29 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -30 208 -2 -29 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -2 -31 207 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -31 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -11 -35 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -10 -36 186 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 -10 -36 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -10 -36 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -22 201 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned -22 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -31 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -31 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -34 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -29 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -23 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -34 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -25 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 run setblock -31 209 -2 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -30 209 -2 minecraft:short_grass keep
return 4
