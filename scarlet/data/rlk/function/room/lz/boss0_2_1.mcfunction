# 구역 건설 (boss0_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -28 200 -10 -25 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -24 200 -28 -23 200 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 200 -20 -6 200 -17 minecraft:deepslate
execute if score #zs room matches 5 run fill -7 200 -30 -4 200 -29 minecraft:gravel
execute if score #zs room matches 5 run fill -24 200 -7 -23 200 -4 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 200 -29 -30 200 -27 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 200 -16 -19 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 -18 -14 200 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill -6 200 -20 -5 200 -17 minecraft:gravel
execute if score #zs room matches 5 run fill -25 200 -14 -24 200 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -35 200 -21 -33 200 -19 minecraft:gravel
execute if score #zs room matches 5 run fill -4 200 -10 -2 200 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 200 -27 -3 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -22 200 -9 -19 200 -8 minecraft:gravel
execute if score #zs room matches 5 run fill -40 204 -36 -40 207 -33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 204 -29 -40 207 -26 minecraft:andesite
execute if score #zs room matches 5 run fill -40 203 -33 -40 205 -32 minecraft:coal_ore
execute if score #zs room matches 5 run fill -32 205 -40 -31 207 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -30 204 -40 -30 204 -40 minecraft:copper_ore
execute if score #zs room matches 5 run fill -35 201 -40 -30 202 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -18 -40 210 -13 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 204 -3 -40 205 -3 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 202 -16 -40 202 -11 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 208 -11 -40 208 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -7 -40 210 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 206 -15 -40 206 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill -36 208 -1 -36 208 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -39 203 -1 -39 205 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -33 203 -1 -29 204 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 203 -35 -1 203 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 -23 -1 210 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 -28 -1 210 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 201 -24 -1 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -1 206 -25 -1 208 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 208 -40 -9 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 204 -40 -11 205 -40 minecraft:iron_ore
execute if score #zs room matches 5 run fill -10 207 -40 -8 209 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -15 204 -40 -11 206 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill -16 208 -40 -16 209 -40 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 204 -2 -1 205 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 201 -11 -1 202 -10 minecraft:andesite
execute if score #zs room matches 5 run fill -1 206 -19 -1 207 -16 minecraft:andesite
execute if score #zs room matches 5 run fill -1 205 -5 -1 205 -2 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 207 -11 -1 210 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -1 206 -5 -1 206 -5 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 207 -1 -6 207 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -10 205 -1 -10 206 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -16 210 -1 -15 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 positioned -9 201 -24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -6 201 -11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -17 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -39 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -28 201 -29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -7 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -20 201 -27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -8 201 -7 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -20 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -7 201 -7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -17 201 -38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -16 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -9 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -30 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -26 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -6 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -32 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -39 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -2 203 -15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -39 203 -31 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -2 203 -33 minecraft:wall_torch[facing=west]
return 6
