# 구역 건설 (normal19_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -14 200 2 -12 200 5 minecraft:gravel
execute if score #zs room matches 3 run fill -12 200 9 -9 200 11 minecraft:gravel
execute if score #zs room matches 3 run fill -13 200 11 -11 200 13 minecraft:moss_block
execute if score #zs room matches 3 run fill -33 200 2 -31 200 4 minecraft:packed_mud
execute if score #zs room matches 3 run fill -40 210 13 -40 210 15 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 1 -40 202 1 minecraft:andesite
execute if score #zs room matches 3 run fill -40 210 16 -40 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 204 14 -40 207 17 minecraft:tuff
execute if score #zs room matches 3 run fill -34 206 0 -30 207 0 minecraft:tuff
execute if score #zs room matches 3 run fill -37 201 0 -37 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -29 208 0 -26 210 0 minecraft:andesite
execute if score #zs room matches 3 run fill -31 203 0 -26 204 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -35 205 0 -34 205 0 minecraft:andesite
execute if score #zs room matches 3 run fill -37 201 19 -35 201 19 minecraft:calcite
execute if score #zs room matches 3 run fill -35 205 19 -30 208 19 minecraft:calcite
execute if score #zs room matches 3 run fill -34 210 19 -34 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -24 201 19 -24 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -29 209 19 -29 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 209 19 -27 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 201 13 -1 210 13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -1 205 6 -1 207 6 minecraft:calcite
execute if score #zs room matches 3 run fill -1 209 9 -1 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -9 201 0 -9 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -10 206 0 -8 208 0 minecraft:calcite
execute if score #zs room matches 3 run fill -14 209 0 -10 210 0 minecraft:andesite
execute if score #zs room matches 3 run fill -19 209 0 -18 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 210 19 -15 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 208 19 -20 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -14 203 19 -10 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -27 201 1 -26 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 2 -25 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 2 -2 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 3 -26 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 4 -24 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 4 -18 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 5 -19 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 6 -5 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 8 -2 201 12 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 14 -15 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 15 -16 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 16 -22 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 1 -18 201 1 minecraft:dirt
execute if score #zs room matches 3 run fill -25 202 1 -18 202 1 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 2 -18 201 3 minecraft:dirt
execute if score #zs room matches 3 run fill -24 202 2 -18 202 3 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 4 -19 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -23 202 4 -19 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 16 -15 201 18 minecraft:dirt
execute if score #zs room matches 3 run fill -21 202 16 -15 202 18 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 7 -31 206 8 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -32 207 7 -31 207 8 minecraft:podzol
execute if score #zs room matches 3 run fill -12 186 9 -4 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -30 186 11 -25 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -11 186 10 -5 186 14 minecraft:dirt
execute if score #zs room matches 5 run fill -11 187 10 -5 188 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 189 10 -5 201 14 minecraft:air
execute if score #zs room matches 6 run fill -29 186 12 -26 186 18 minecraft:dirt
execute if score #zs room matches 6 run fill -29 187 12 -26 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -29 189 12 -26 201 18 minecraft:air
execute if score #zs room matches 6 positioned -30 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -34 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -14 201 6 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -4 201 9 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -12 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -33 201 13 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned -20 203 3 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -27 201 11 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -23 203 4 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -8 201 15 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -2 202 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -31 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -32 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -24 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -37 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -33 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -5 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -4 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -11 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -6 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -13 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -36 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -3 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -9 201 9 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -31 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -22 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -30 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -12 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 run setblock -31 208 7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -31 208 8 minecraft:cherry_leaves[persistent=true] keep
return 7
