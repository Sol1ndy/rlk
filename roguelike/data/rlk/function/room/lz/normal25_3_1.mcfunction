# 구역 건설 (normal25_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 5 200 -33 8 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -18 200 -3 -14 200 -2 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 200 -38 16 200 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 200 -10 6 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 2 200 -31 6 200 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill -2 200 -13 2 200 -10 minecraft:gravel
execute if score #zs room matches 4 run fill -1 200 -6 2 200 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 -16 -20 207 -13 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 207 -12 -20 208 -12 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 205 -10 -20 205 -10 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 209 -11 -20 210 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 209 -6 -20 210 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -20 -1 202 -20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -9 205 -20 -8 208 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -3 202 -20 -3 203 -20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -5 208 -20 -1 208 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -16 201 -20 -13 202 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 -1 -20 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -4 201 -1 -4 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -6 201 -1 -4 202 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -2 202 -1 -1 203 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 204 -25 0 206 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 208 -37 0 209 -37 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 208 -28 0 210 -24 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -38 minecraft:tuff
execute if score #zs room matches 4 run fill 0 208 -25 0 209 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -40 19 203 -38 minecraft:andesite
execute if score #zs room matches 4 run fill 19 202 -31 19 202 -26 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 207 -39 19 209 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 -26 19 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 -40 4 204 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 15 204 -40 17 207 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 201 -40 4 202 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 202 -14 19 205 -12 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -20 19 207 -18 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 201 -2 19 202 -2 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 207 -17 19 210 -15 minecraft:andesite
execute if score #zs room matches 4 run fill 19 208 -5 19 210 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 201 -15 19 201 -11 minecraft:copper_ore
execute if score #zs room matches 4 run fill 15 201 -1 15 201 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 210 -1 13 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 1 209 -1 4 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 10 206 -1 12 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 10 201 -1 12 201 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 17 209 -1 17 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 13 201 -36 13 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -35 12 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -34 10 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -32 9 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -31 10 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -29 8 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -29 12 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -28 6 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -27 4 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -26 5 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -25 3 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -25 13 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -22 12 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -21 6 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -21 10 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -20 9 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -20 11 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -13 -10 201 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -12 -13 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -10 -14 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -10 -8 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -9 -5 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -8 -7 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -7 -13 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -7 -9 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -6 -10 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -4 10 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -4 15 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -3 9 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -3 15 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -34 12 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -34 12 202 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -32 10 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -32 10 202 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -27 9 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -27 9 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -26 6 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 -26 6 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -26 10 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -26 10 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -25 5 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 -25 5 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -25 11 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -25 11 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -11 -10 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -11 -10 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -10 -13 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -13 202 -10 -13 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -10 -9 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 -10 -9 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -10 -6 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 202 -10 -6 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -8 -11 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 -8 -11 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -7 -12 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -7 -12 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -7 -10 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 -7 -10 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -4 13 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -4 13 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -3 14 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 -3 14 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -10 -5 201 -10 minecraft:stone
execute if score #zs room matches 5 run fill -5 202 -10 -5 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -14 -7 202 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -9 203 -14 -7 203 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -15 -5 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 -15 -5 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -14 -5 202 -11 minecraft:stone
execute if score #zs room matches 5 run fill -6 203 -14 -5 203 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -12 -7 202 -11 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 -12 -7 203 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -37 12 207 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 11 208 -37 12 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -8 -12 207 -8 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 208 -8 -12 208 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -36 12 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -36 12 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -35 11 207 -35 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -35 11 208 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -10 -11 207 -9 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -10 -11 208 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -9 -13 207 -8 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -9 -13 208 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -3 13 207 -2 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -3 13 208 -2 minecraft:tuff
execute if score #zs room matches 5 positioned 11 202 -22 run function rlk:room/prop/m_work
execute if score #zs room matches 5 positioned 16 201 -19 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 5 positioned 2 201 -20 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 6 203 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 6 201 -34 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 8 201 -17 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 3 201 -31 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 0 201 -12 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 3 202 -23 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -6 201 -5 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -2 201 -4 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned 15 201 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 0 201 -3 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 1 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 9 203 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 6 202 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 13 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 7 202 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 7 201 -12 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 18 201 -36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 9 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -9 204 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -19 203 -19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 18 203 -25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 18 203 -24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 18 203 -6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 10 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -10 203 -2 minecraft:wall_torch[facing=north]
return 6
