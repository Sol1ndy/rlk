# 구역 건설 (boss1_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill -32 200 -28 -29 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -19 200 -8 -17 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 -12 -34 200 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill -16 200 -21 -15 200 -18 minecraft:deepslate
execute if score #zs room matches 5 run fill -34 200 -6 -33 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -25 200 -22 -24 200 -20 minecraft:deepslate
execute if score #zs room matches 5 run fill -35 200 -21 -32 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -21 200 -18 -19 200 -15 minecraft:gravel
execute if score #zs room matches 5 run fill -16 200 -22 -13 200 -20 minecraft:deepslate
execute if score #zs room matches 5 run fill -17 200 -29 -16 200 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 205 -36 -40 206 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -37 -40 203 -37 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 207 -32 -40 209 -30 minecraft:coal_ore
execute if score #zs room matches 5 run fill -24 204 -40 -22 206 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -32 208 -40 -28 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -40 207 -40 -36 207 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -34 204 -40 -34 206 -40 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 208 -3 -40 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 201 -10 -40 204 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -9 -40 210 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -40 202 -4 -40 205 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 210 -1 -37 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill -34 209 -1 -30 210 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill -29 207 -1 -28 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -26 210 -1 -23 210 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill -34 204 -1 -30 207 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 204 -31 -1 207 -30 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -32 -1 210 -31 minecraft:copper_ore
execute if score #zs room matches 5 run fill -1 204 -36 -1 207 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill -7 210 -40 -2 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -13 203 -40 -13 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 203 -40 -11 204 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -15 209 -40 -12 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -5 206 -40 -5 209 -40 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 210 -7 -1 210 -7 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 201 -14 -1 204 -9 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 201 -14 -1 202 -11 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 -6 -1 201 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -6 210 -1 -6 210 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -9 206 -1 -9 208 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -4 201 -1 -3 201 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -6 210 -1 -1 210 -1 minecraft:copper_ore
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
execute if score #zs room matches 5 positioned -31 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -36 201 -20 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -17 201 -25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -26 201 -30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -33 201 -6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -18 201 -26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -38 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -35 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -33 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -37 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -18 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -14 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 run setblock -39 203 -37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -2 203 -27 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -39 203 -38 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 -21 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -29 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -24 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -39 203 -19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -2 203 -2 minecraft:wall_torch[facing=west]
return 6
