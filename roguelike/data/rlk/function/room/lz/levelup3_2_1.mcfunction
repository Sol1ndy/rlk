# 구역 건설 (levelup3_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -36 200 16 -32 200 18 minecraft:gravel
execute if score #zs room matches 3 run fill -33 200 -2 -31 200 0 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -40 205 -5 -40 205 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 202 -3 -40 204 -2 minecraft:coal_ore
execute if score #zs room matches 3 run fill -40 209 -7 -40 210 -5 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 205 -9 -21 205 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 206 -14 -21 207 -11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 205 -2 -21 205 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -21 206 -2 -21 208 -2 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 204 -20 -32 205 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -40 205 -20 -40 207 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -32 205 -20 -32 205 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 203 -20 -31 203 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -27 203 -20 -25 204 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -29 202 -20 -29 202 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -40 206 2 -40 206 2 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 209 19 -40 210 19 minecraft:tuff
execute if score #zs room matches 3 run fill -40 209 19 -40 210 19 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 14 -40 204 14 minecraft:copper_ore
execute if score #zs room matches 3 run fill -21 208 1 -21 210 1 minecraft:andesite
execute if score #zs room matches 3 run fill -21 203 10 -21 206 10 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 209 9 -21 210 14 minecraft:deepslate
execute if score #zs room matches 3 run fill -37 201 19 -33 202 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -28 204 19 -25 207 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill -31 205 19 -26 208 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill -24 201 19 -21 201 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill -24 206 19 -23 207 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -16 -35 201 -16 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -15 -38 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -35 201 -15 -32 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -14 -39 201 -14 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 -14 -31 201 -14 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 -13 -31 201 -12 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -8 -39 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 -8 -33 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -38 201 -7 -34 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -38 201 -5 -38 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 -5 -35 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -5 -25 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 2 -36 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 3 -37 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 4 -39 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 13 -29 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 14 -39 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 14 -37 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 15 -38 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -14 -38 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -38 202 -14 -38 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 -14 -34 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -35 202 -14 -34 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 -13 -39 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -39 202 -13 -39 202 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -13 -36 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -37 202 -13 -36 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 -13 -33 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -33 202 -13 -33 202 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -6 -26 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -26 202 -6 -26 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 -5 -39 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -39 202 -5 -39 202 3 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -4 -38 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -38 202 -4 -38 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -3 -36 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -37 202 -3 -36 202 1 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 2 -37 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -37 202 2 -37 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 14 -38 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -38 202 14 -38 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -6 -27 201 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill -27 202 -6 -27 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 -6 -25 201 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill -25 202 -6 -25 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 -11 -25 202 -7 minecraft:stone
execute if score #zs room matches 4 run fill -32 203 -11 -25 203 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -14 -37 207 -14 minecraft:deepslate
execute if score #zs room matches 4 run fill -37 208 -14 -37 208 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -5 -37 207 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill -37 208 -5 -37 208 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -15 -36 207 -15 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 -15 -36 208 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -14 -36 207 -14 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 -14 -36 208 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -5 -36 207 -4 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 -5 -36 208 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -4 -37 207 -4 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 -4 -37 208 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -40 186 6 -30 199 11 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 186 7 -31 186 10 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 187 7 -31 188 10 minecraft:lava
execute if score #zs room matches 5 run fill -39 189 7 -31 201 10 minecraft:air
execute if score #zs room matches 5 positioned -39 201 11 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned -33 201 -16 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned -30 201 9 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -29 201 5 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned -37 203 1 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -35 203 -10 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -34 202 -6 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -35 201 -19 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned -37 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -31 201 1 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -23 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -23 201 0 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -23 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -37 202 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -29 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -27 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 run setblock -37 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -39 204 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -22 203 -10 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -39 205 -2 minecraft:wall_torch[facing=east]
return 6
