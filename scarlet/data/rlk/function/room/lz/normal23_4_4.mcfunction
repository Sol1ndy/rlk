# 구역 건설 (normal23_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 -29 -36 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -35 200 -34 -34 200 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 200 -32 -32 200 -31 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 -32 -40 210 -29 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 -39 -40 210 -39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -37 -40 210 -37 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 201 -36 -21 202 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -21 204 -40 -21 204 -39 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -33 -21 205 -31 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 203 -40 -27 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -27 206 -40 -24 207 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -40 202 -40 -35 202 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -31 210 -40 -31 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 208 -21 -22 208 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -24 201 -21 -24 203 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -25 202 -21 -25 202 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -38 201 -21 -38 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -27 203 -21 -25 203 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -21 -26 202 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -24 201 -36 -23 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -35 -22 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -34 -25 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -26 -24 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -24 -22 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -34 -23 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -34 -23 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -33 -22 201 -25 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -33 -22 202 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -26 -23 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -26 -23 202 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -24 202 -35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -24 203 -27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -22 203 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -24 203 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -33 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -26 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -27 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -27 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -23 203 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -34 201 -39 run function rlk:room/prop/i_petal
return 3
