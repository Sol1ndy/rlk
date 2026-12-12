# 구역 건설 (root5_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -9 200 15 -6 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -14 200 17 -12 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -3 200 -9 -2 200 -6 minecraft:deepslate
execute if score #zs room matches 3 run fill -3 200 11 -2 200 12 minecraft:gravel
execute if score #zs room matches 3 run fill -20 203 -20 -20 206 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 202 -4 -20 204 -4 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 203 -9 -20 205 -8 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 205 -14 -20 207 -9 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 207 -11 -20 210 -9 minecraft:andesite
execute if score #zs room matches 4 run fill -20 208 -16 -20 210 -14 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 201 -11 -1 202 -10 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 204 -13 -1 207 -10 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 210 -18 -1 210 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 208 -18 -1 210 -16 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 204 -20 -11 206 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 201 -20 -19 202 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -14 201 -20 -12 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 208 15 -20 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 11 -20 205 16 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 206 11 -20 209 11 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 205 5 -1 208 9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 204 13 -1 207 16 minecraft:andesite
execute if score #zs room matches 4 run fill -1 202 3 -1 204 5 minecraft:tuff
execute if score #zs room matches 4 run fill -18 203 19 -15 206 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -11 208 19 -9 210 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -16 210 19 -13 210 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -12 -16 201 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -11 -19 201 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -11 -15 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -6 -12 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -2 -16 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -2 -2 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -1 -17 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 0 -18 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 1 -19 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 7 -2 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -7 -18 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -7 -18 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 -6 -17 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -5 -16 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -4 -18 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -4 -18 202 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 0 -2 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 0 -2 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 5 -5 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 5 -5 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 6 -17 206 8 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 207 6 -17 207 8 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -17 -9 206 -16 minecraft:stone
execute if score #zs room matches 4 run fill -10 207 -17 -9 207 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 5 -17 206 5 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 5 -17 207 5 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 6 -19 206 8 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 6 -19 207 8 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 0 -19 207 0 minecraft:deepslate
execute if score #zs room matches 4 run fill -19 208 0 -19 208 0 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -4 -19 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 -4 -19 208 -1 minecraft:tuff
execute if score #zs room matches 4 positioned -19 201 -13 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 4 positioned -6 201 -14 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 4 positioned -2 203 2 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 4 positioned -15 201 -12 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned -17 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -12 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -16 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -9 201 -18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -12 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -3 202 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock -2 203 11 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock -10 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock -2 205 0 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock -5 203 -19 minecraft:wall_torch[facing=south]
return 5
