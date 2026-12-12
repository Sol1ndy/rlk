# 구역 건설 (root1_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 13 -27 200 15 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 1 -40 210 6 minecraft:andesite
execute if score #zs room matches 2 run fill -40 205 13 -40 208 18 minecraft:andesite
execute if score #zs room matches 2 run fill -40 201 4 -40 203 6 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 4 -40 210 4 minecraft:tuff
execute if score #zs room matches 2 run fill -40 203 11 -40 206 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 19 -21 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -21 202 6 -21 204 8 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 5 -21 202 9 minecraft:tuff
execute if score #zs room matches 2 run fill -21 202 7 -21 203 11 minecraft:copper_ore
execute if score #zs room matches 2 run fill -27 201 0 -26 202 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -32 208 0 -31 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill -31 209 0 -27 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -34 205 0 -33 205 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -37 205 19 -36 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill -36 202 19 -32 202 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -29 201 19 -29 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill -27 201 19 -26 202 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -29 201 2 -29 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 5 -30 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 6 -39 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 6 -35 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 7 -38 201 8 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 1 -39 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 1 -39 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 1 -30 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -31 202 1 -30 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 4 -38 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 4 -38 202 6 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 4 -32 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -32 202 4 -32 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 5 -35 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 5 -35 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 1 -32 202 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 203 1 -32 203 2 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 3 -35 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 203 3 -35 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 3 -32 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -32 203 3 -32 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 4 -35 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 203 4 -35 203 4 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 1 -27 207 1 minecraft:stone
execute if score #zs room matches 2 run fill -29 208 1 -27 208 1 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 3 -33 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -34 208 3 -33 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned -27 201 4 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -37 201 18 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -32 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -30 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -26 201 10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -22 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -26 203 1 minecraft:wall_torch[facing=south]
return 3
