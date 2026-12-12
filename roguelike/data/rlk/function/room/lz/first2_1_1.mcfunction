# 구역 건설 (first2_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 12 -12 200 13 minecraft:deepslate
execute if score #zs room matches 2 run fill -11 200 11 -8 200 12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 4 -20 210 7 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 1 -20 204 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 5 -20 202 7 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 207 16 -1 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 18 -1 209 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 201 1 -1 204 5 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 18 -1 204 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 1 -1 202 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 208 0 -6 208 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -9 205 0 -5 206 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 206 0 -7 208 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 209 0 -16 209 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -9 207 0 -7 209 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -11 209 19 -7 209 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 19 -17 201 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 19 -8 210 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 12 -3 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 13 -2 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 14 -5 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 15 -14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 16 -15 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 16 -9 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 17 -15 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 17 -8 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 17 -2 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 14 -3 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 14 -3 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 15 -5 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 15 -5 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 16 -6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -8 202 16 -6 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 16 -2 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 202 16 -2 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 17 -16 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 17 -16 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 17 -6 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -7 202 17 -6 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 18 -15 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 18 -15 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned -5 201 7 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned -4 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -5 201 1 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -9 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -2 202 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -2 203 2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -8 203 1 minecraft:wall_torch[facing=south]
return 3
