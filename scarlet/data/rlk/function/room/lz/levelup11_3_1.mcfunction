# 구역 건설 (levelup11_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 40 -21 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 41 -21 208 58 minecraft:air
execute if score #zs room matches 1 run fill -39 209 41 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 3 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -39 200 57 -36 200 58 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 200 50 -5 200 53 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -8 200 52 -6 200 55 minecraft:deepslate
execute if score #zs room matches 3 run fill -26 200 45 -24 200 47 minecraft:gravel
execute if score #zs room matches 3 run fill -9 200 53 -7 200 54 minecraft:gravel
execute if score #zs room matches 3 run fill -31 200 46 -30 200 47 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 200 54 -14 200 55 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 202 46 -40 203 47 minecraft:tuff
execute if score #zs room matches 3 run fill -40 204 50 -40 206 50 minecraft:cobblestone
execute if score #zs room matches 3 run fill -31 201 40 -28 203 40 minecraft:tuff
execute if score #zs room matches 3 run fill -32 207 40 -27 210 40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 207 40 -32 210 40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -30 206 40 -29 209 40 minecraft:coal_ore
execute if score #zs room matches 3 run fill -32 208 40 -31 210 40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -39 204 40 -36 205 40 minecraft:coal_ore
execute if score #zs room matches 3 run fill -36 201 59 -35 201 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill -30 206 59 -30 207 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill -33 202 59 -30 203 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill -28 207 59 -24 209 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill -37 201 59 -35 201 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 206 54 -1 206 55 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 42 -1 204 45 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -1 202 40 -1 203 44 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 203 49 -1 205 53 minecraft:andesite
execute if score #zs room matches 3 run fill -8 206 40 -4 207 40 minecraft:coal_ore
execute if score #zs room matches 3 run fill -2 208 40 -1 210 40 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -9 201 40 -8 201 40 minecraft:deepslate
execute if score #zs room matches 3 run fill -14 207 40 -14 207 40 minecraft:deepslate
execute if score #zs room matches 3 run fill -17 204 59 -15 204 59 minecraft:deepslate
execute if score #zs room matches 3 run fill -18 210 59 -17 210 59 minecraft:iron_ore
execute if score #zs room matches 3 run fill -7 201 59 -6 202 59 minecraft:andesite
execute if score #zs room matches 3 run fill -12 205 59 -8 206 59 minecraft:deepslate
execute if score #zs room matches 3 run fill -14 205 59 -14 206 59 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -17 204 59 -13 207 59 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 40 -21 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 41 -21 210 58 minecraft:air
execute if score #zs room matches 3 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 3 run fill -18 201 41 -18 201 45 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 41 -6 201 41 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 42 -6 201 43 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 44 -17 201 45 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 44 -7 201 47 minecraft:tuff
execute if score #zs room matches 3 run fill -16 201 45 -16 201 45 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 45 -8 201 48 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 46 -15 201 48 minecraft:tuff
execute if score #zs room matches 3 run fill -14 201 47 -14 201 49 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 47 -9 201 48 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 48 -11 201 49 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 49 -10 201 49 minecraft:tuff
execute if score #zs room matches 3 run fill -28 201 50 -25 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 51 -28 201 51 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 51 -25 201 54 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 52 -29 201 52 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 53 -31 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 55 -23 201 55 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 56 -23 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 57 -30 201 57 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 57 -24 201 57 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 58 -28 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 41 -9 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 41 -9 202 46 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 42 -8 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -8 202 42 -8 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 44 -12 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 44 -12 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 45 -12 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 45 -12 202 45 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 46 -12 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 46 -12 202 46 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 47 -11 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -13 202 47 -11 202 47 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 51 -26 201 51 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -27 202 51 -26 202 51 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 52 -28 201 52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -28 202 52 -28 202 52 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 52 -26 201 54 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -26 202 52 -26 202 54 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 53 -30 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -30 202 53 -30 202 53 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 55 -30 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -30 202 55 -30 202 56 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 55 -25 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -25 202 55 -25 202 57 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 56 -29 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -29 202 56 -29 202 57 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 56 -24 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 56 -24 202 56 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 57 -26 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -28 202 57 -26 202 57 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 52 -27 202 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -27 203 52 -27 203 56 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 53 -28 202 53 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -28 203 53 -28 203 53 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 55 -28 202 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -28 203 55 -28 203 56 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 55 -26 202 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -26 203 55 -26 203 56 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 51 -11 206 52 minecraft:stone
execute if score #zs room matches 4 run fill -12 207 51 -11 207 52 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 41 -13 207 43 minecraft:deepslate
execute if score #zs room matches 4 run fill -15 208 41 -13 208 43 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 58 -25 207 58 minecraft:deepslate
execute if score #zs room matches 4 run fill -27 208 58 -25 208 58 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 41 -16 207 43 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 41 -16 208 43 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 41 -12 207 43 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 41 -12 208 43 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 53 -29 207 55 minecraft:stone
execute if score #zs room matches 4 run fill -29 208 53 -29 208 55 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 54 -30 207 54 minecraft:stone
execute if score #zs room matches 4 run fill -30 208 54 -30 208 54 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 54 -28 207 54 minecraft:stone
execute if score #zs room matches 4 run fill -28 208 54 -28 208 54 minecraft:tuff
execute if score #zs room matches 4 run fill -40 186 46 -30 199 50 minecraft:deepslate
execute if score #zs room matches 5 run fill -40 186 51 -34 199 59 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 186 47 -31 186 49 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 187 47 -31 188 49 minecraft:lava
execute if score #zs room matches 6 run fill -39 189 47 -31 201 49 minecraft:air
execute if score #zs room matches 6 run fill -39 186 52 -35 186 58 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 187 52 -35 188 58 minecraft:lava
execute if score #zs room matches 6 run fill -39 189 52 -35 201 58 minecraft:air
execute if score #zs room matches 6 positioned -8 201 52 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -20 201 55 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 6 positioned -24 201 41 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -25 202 50 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned -12 203 47 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -14 202 49 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 6 positioned -23 201 44 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -15 201 56 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned -17 201 51 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -24 201 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -14 202 48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -22 201 41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -7 201 48 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock -33 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -7 204 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -2 203 45 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -2 203 55 minecraft:wall_torch[facing=west]
return 7
