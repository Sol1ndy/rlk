# 구역 건설 (normal20_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -11 200 35 -9 200 37 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -11 200 23 -8 200 25 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 202 0 -20 203 5 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 204 4 -20 205 7 minecraft:andesite
execute if score #zs room matches 3 run fill -20 204 5 -20 204 5 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 207 10 -20 209 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 207 5 -20 207 8 minecraft:tuff
execute if score #zs room matches 3 run fill -1 209 15 -1 210 16 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -1 210 14 -1 210 18 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -1 202 19 -1 204 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 209 2 -1 210 2 minecraft:andesite
execute if score #zs room matches 3 run fill -1 210 9 -1 210 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -15 204 0 -13 206 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -16 207 0 -12 210 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill -17 208 0 -16 209 0 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -8 208 0 -8 208 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 205 0 -19 205 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 202 24 -20 204 25 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -20 205 39 -20 206 39 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -20 202 21 -20 203 22 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 205 32 -20 207 32 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -20 201 33 -20 202 37 minecraft:tuff
execute if score #zs room matches 3 run fill -20 210 33 -20 210 34 minecraft:iron_ore
execute if score #zs room matches 3 run fill -1 207 30 -1 208 33 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -1 210 31 -1 210 35 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 204 35 -1 204 37 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 203 39 -2 204 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 206 39 -6 206 39 minecraft:andesite
execute if score #zs room matches 3 run fill -16 210 39 -14 210 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -8 207 39 -3 207 39 minecraft:tuff
execute if score #zs room matches 3 run fill -12 206 39 -8 207 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 3 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 3 run fill -6 201 15 -2 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 16 -5 201 24 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 16 -2 201 16 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 17 -15 201 17 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 18 -15 201 24 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 21 -16 201 21 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 22 -18 201 22 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 23 -19 201 23 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 24 -2 201 24 minecraft:tuff
execute if score #zs room matches 3 run fill -14 201 25 -13 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 26 -13 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 29 -19 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 30 -18 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 31 -14 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 16 -3 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 202 16 -3 202 17 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 17 -2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -2 202 17 -2 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 18 -16 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 18 -16 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 18 -4 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 18 -4 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 19 -19 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 19 -19 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 19 -16 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 19 -16 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 20 -17 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 20 -17 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 22 -16 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 22 -16 202 30 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 23 -18 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 23 -18 202 29 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 23 -2 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 23 -2 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 24 -19 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 24 -19 202 28 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 25 -15 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 25 -15 202 30 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 26 -14 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 26 -14 202 30 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 18 -3 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 203 18 -3 203 22 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 19 -17 202 19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 203 19 -17 203 19 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 19 -2 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -2 203 19 -2 203 22 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 11 -10 207 11 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 208 11 -10 208 11 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 12 -10 207 12 minecraft:stone
execute if score #zs room matches 4 run fill -11 208 12 -10 208 12 minecraft:tuff
execute if score #zs room matches 4 run fill -11 186 26 -3 199 33 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 186 33 -13 199 39 minecraft:deepslate
execute if score #zs room matches 5 run fill -10 186 27 -4 186 32 minecraft:deepslate
execute if score #zs room matches 5 run fill -10 187 27 -4 188 32 minecraft:lava
execute if score #zs room matches 6 run fill -10 189 27 -4 201 32 minecraft:air
execute if score #zs room matches 6 run fill -19 186 34 -14 186 38 minecraft:deepslate
execute if score #zs room matches 6 run fill -19 187 34 -14 188 38 minecraft:lava
execute if score #zs room matches 6 run fill -19 189 34 -14 201 38 minecraft:air
execute if score #zs room matches 6 positioned -2 201 7 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -7 201 7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -7 201 13 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -14 201 15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -10 201 37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -5 201 33 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -6 201 2 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned -5 202 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -14 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -6 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -16 203 25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -8 201 26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 run setblock -19 205 18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -4 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -2 203 8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -2 203 25 minecraft:wall_torch[facing=west]
return 7
