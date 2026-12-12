# 구역 건설 (levelup8_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -32 41 200 -29 minecraft:gravel
execute if score #zs room matches 3 run fill 49 200 -36 51 200 -35 minecraft:gravel
execute if score #zs room matches 3 run fill 45 200 -39 48 200 -38 minecraft:deepslate
execute if score #zs room matches 3 run fill 20 206 -35 20 208 -32 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 20 201 -23 20 203 -23 minecraft:copper_ore
execute if score #zs room matches 3 run fill 28 210 -40 29 210 -40 minecraft:coal_ore
execute if score #zs room matches 3 run fill 38 210 -40 39 210 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -40 33 203 -40 minecraft:coal_ore
execute if score #zs room matches 3 run fill 36 207 -40 36 207 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 30 207 -40 33 210 -40 minecraft:deepslate
execute if score #zs room matches 3 run fill 38 210 -40 39 210 -40 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 21 201 -21 21 203 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 26 209 -21 30 210 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 27 204 -21 32 205 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 201 -29 59 203 -28 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 201 -34 59 204 -34 minecraft:tuff
execute if score #zs room matches 3 run fill 54 204 -40 58 205 -40 minecraft:andesite
execute if score #zs room matches 3 run fill 51 206 -40 52 207 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 57 209 -40 57 210 -40 minecraft:andesite
execute if score #zs room matches 3 run fill 54 209 -21 58 209 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill 53 209 -21 55 210 -21 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -39 39 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 51 201 -34 51 201 -30 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 -33 50 201 -32 minecraft:tuff
execute if score #zs room matches 3 run fill 49 201 -32 49 201 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 48 201 -31 48 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 52 201 -29 58 201 -29 minecraft:tuff
execute if score #zs room matches 3 run fill 32 201 -28 32 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 57 201 -28 58 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -27 30 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 29 201 -26 29 201 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -26 35 201 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 45 201 -26 46 201 -23 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 -26 50 201 -25 minecraft:tuff
execute if score #zs room matches 3 run fill 56 201 -26 57 201 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 36 201 -25 44 201 -25 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 -25 56 201 -25 minecraft:tuff
execute if score #zs room matches 3 run fill 37 201 -24 37 201 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 47 201 -24 47 201 -24 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 -24 55 201 -24 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 -31 50 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 50 202 -31 50 202 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 -29 51 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 51 202 -29 51 202 -29 minecraft:tuff
execute if score #zs room matches 3 run fill 53 201 -28 56 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 53 202 -28 56 202 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -27 31 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 31 202 -27 31 202 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -26 30 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 30 202 -26 30 202 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 32 201 -26 32 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 32 202 -26 32 202 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 -26 55 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 51 202 -26 55 202 -26 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -25 35 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 33 202 -25 35 202 -25 minecraft:tuff
execute if score #zs room matches 3 run fill 36 201 -24 36 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 36 202 -24 36 202 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 38 201 -24 44 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 38 202 -24 44 202 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -22 31 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 31 202 -22 31 202 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 35 201 -22 35 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 35 202 -22 35 202 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -25 32 202 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 31 203 -25 32 203 -23 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -24 35 202 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 33 203 -24 35 203 -23 minecraft:tuff
execute if score #zs room matches 3 run fill 32 201 -22 34 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 32 203 -22 34 203 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 -28 52 207 -27 minecraft:deepslate
execute if score #zs room matches 3 run fill 51 208 -28 52 208 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 45 201 -22 47 207 -22 minecraft:deepslate
execute if score #zs room matches 3 run fill 45 208 -22 47 208 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 27 201 -34 28 207 -33 minecraft:stone
execute if score #zs room matches 3 run fill 27 208 -34 28 208 -33 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -29 31 207 -28 minecraft:stone
execute if score #zs room matches 3 run fill 30 208 -29 31 208 -28 minecraft:tuff
execute if score #zs room matches 3 positioned 54 201 -35 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned 52 201 -22 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned 48 201 -33 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned 55 201 -38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 49 201 -36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 28 201 -36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 54 201 -30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 49 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 37 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock 25 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 38 205 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 58 203 -26 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 21 203 -24 minecraft:wall_torch[facing=east]
return 4
