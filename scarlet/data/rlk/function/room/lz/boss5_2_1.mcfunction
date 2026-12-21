# 구역 건설 (boss5_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -29 200 21 -28 200 22 minecraft:gravel
execute if score #zs room matches 5 run fill -46 200 24 -45 200 26 minecraft:gravel
execute if score #zs room matches 5 run fill -38 200 3 -37 200 5 minecraft:cobblestone
execute if score #zs room matches 5 run fill -52 200 36 -51 200 37 minecraft:deepslate
execute if score #zs room matches 5 run fill -27 200 37 -26 200 38 minecraft:gravel
execute if score #zs room matches 5 run fill -34 200 6 -32 200 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill -56 200 33 -55 200 36 minecraft:deepslate
execute if score #zs room matches 5 run fill -59 200 37 -56 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 15 -35 200 16 minecraft:gravel
execute if score #zs room matches 5 run fill -38 200 28 -34 200 31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 9 -32 200 12 minecraft:gravel
execute if score #zs room matches 5 run fill -60 203 14 -60 204 18 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 202 1 -60 203 4 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 209 0 -60 209 3 minecraft:andesite
execute if score #zs room matches 5 run fill -60 204 3 -60 205 4 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 205 8 -60 205 8 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -47 208 0 -42 210 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -58 204 0 -53 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill -53 202 0 -53 203 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -44 204 0 -42 206 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -57 205 0 -54 208 0 minecraft:tuff
execute if score #zs room matches 5 run fill -60 201 27 -60 204 29 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 206 25 -60 206 30 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 207 25 -60 208 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 202 27 -60 204 32 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 205 31 -60 208 35 minecraft:andesite
execute if score #zs room matches 5 run fill -60 204 31 -60 205 33 minecraft:tuff
execute if score #zs room matches 5 run fill -44 208 39 -42 208 39 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 206 39 -55 209 39 minecraft:tuff
execute if score #zs room matches 5 run fill -46 202 39 -43 203 39 minecraft:deepslate
execute if score #zs room matches 5 run fill -45 202 39 -45 202 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -49 204 39 -45 207 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 201 4 -21 202 7 minecraft:copper_ore
execute if score #zs room matches 5 run fill -21 206 1 -21 209 1 minecraft:andesite
execute if score #zs room matches 5 run fill -21 206 6 -21 208 11 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 210 0 -21 210 1 minecraft:andesite
execute if score #zs room matches 5 run fill -36 208 0 -31 210 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill -25 201 0 -23 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill -33 203 0 -32 203 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill -21 201 22 -21 204 23 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 208 29 -21 210 34 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 201 22 -21 201 22 minecraft:copper_ore
execute if score #zs room matches 5 run fill -21 206 24 -21 208 28 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 207 38 -21 210 38 minecraft:coal_ore
execute if score #zs room matches 5 run fill -37 202 39 -35 204 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -38 203 39 -34 206 39 minecraft:andesite
execute if score #zs room matches 5 run fill -22 202 39 -22 205 39 minecraft:andesite
execute if score #zs room matches 5 run fill -30 202 39 -26 204 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill -37 205 39 -34 207 39 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 positioned -47 201 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -48 201 24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -40 201 12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -47 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -53 201 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -30 201 2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -58 201 29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -33 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -33 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -45 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -38 201 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -55 201 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -33 201 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock -59 203 22 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -49 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -59 203 13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -22 203 32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -25 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -37 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -59 203 31 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -32 203 38 minecraft:wall_torch[facing=north]
return 6
