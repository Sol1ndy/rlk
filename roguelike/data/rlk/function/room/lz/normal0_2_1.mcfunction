# 구역 건설 (normal0_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 15 200 -25 16 200 -23 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 200 -37 -9 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill 5 200 -29 8 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 -34 -8 200 -32 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 209 -25 -20 210 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 207 -37 -20 210 -32 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -35 -20 206 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 206 -31 -20 207 -27 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 208 -36 -20 210 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 207 -29 -20 210 -24 minecraft:iron_ore
execute if score #zs room matches 4 run fill -18 201 -40 -18 203 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -4 206 -40 -4 208 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -8 208 -40 -5 208 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -20 207 -40 -17 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -7 201 -40 -6 201 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 202 -21 -5 203 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -12 205 -21 -9 206 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill -9 206 -21 -5 206 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -12 208 -21 -12 209 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -5 210 -21 -5 210 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -13 209 -21 -11 209 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 206 -39 19 207 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -40 19 208 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 202 -40 19 203 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -24 19 207 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill 7 210 -40 7 210 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 14 207 -40 17 210 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 6 206 -40 11 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 14 206 -40 15 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 6 206 -40 10 208 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 14 210 -40 18 210 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 203 -12 0 206 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 0 203 -18 0 205 -17 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 205 -6 0 207 -3 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 207 -11 0 209 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 208 -7 0 210 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 19 208 -13 19 210 -8 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 207 -10 19 207 -7 minecraft:andesite
execute if score #zs room matches 4 run fill 19 208 -9 19 208 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 14 210 -1 17 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 5 206 -1 9 208 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 208 -1 2 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 208 -1 7 209 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 205 -1 14 205 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 8 202 -1 12 202 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 7 201 -39 8 201 -39 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -39 13 201 -39 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -38 7 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -38 13 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -35 12 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -33 -12 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -32 -11 201 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -31 -13 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -31 -10 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -25 -12 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -24 -19 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -23 -18 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -10 12 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -9 2 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -7 1 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -7 11 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -6 3 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -39 11 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 -39 11 202 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -38 8 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 -38 8 202 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -38 12 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 -38 12 202 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -30 -12 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -30 -12 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -28 -17 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -28 -17 202 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -28 -12 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 -28 -12 202 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -26 -15 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -26 -15 202 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -25 -13 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 -25 -13 202 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -24 -18 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -24 -18 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -9 11 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 -9 11 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -7 3 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 -7 3 202 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -36 4 207 -36 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 208 -36 4 208 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -28 -15 207 -27 minecraft:deepslate
execute if score #zs room matches 4 run fill -15 208 -28 -15 208 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -22 -12 207 -22 minecraft:deepslate
execute if score #zs room matches 4 run fill -15 208 -22 -12 208 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -37 4 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -37 4 208 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -28 -16 207 -27 minecraft:stone
execute if score #zs room matches 4 run fill -16 208 -28 -16 208 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -24 -12 207 -23 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -24 -12 208 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -22 -16 207 -22 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -22 -16 208 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -12 186 -40 0 199 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 186 -30 0 199 -21 minecraft:deepslate
execute if score #zs room matches 6 run fill 0 186 -18 7 199 -12 minecraft:deepslate
execute if score #zs room matches 7 run fill 9 186 -18 19 199 -12 minecraft:deepslate
execute if score #zs room matches 8 run fill -11 186 -39 -1 186 -36 minecraft:deepslate
execute if score #zs room matches 8 run fill -11 187 -39 -1 188 -36 minecraft:lava
execute if score #zs room matches 8 run fill -11 189 -39 -1 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -7 186 -29 -1 186 -22 minecraft:deepslate
execute if score #zs room matches 9 run fill -7 187 -29 -1 188 -22 minecraft:lava
execute if score #zs room matches 9 run fill -7 189 -29 -1 201 -22 minecraft:air
execute if score #zs room matches 9 run fill 1 186 -17 6 186 -13 minecraft:deepslate
execute if score #zs room matches 9 run fill 1 187 -17 6 188 -13 minecraft:lava
execute if score #zs room matches 10 run fill 1 189 -17 6 201 -13 minecraft:air
execute if score #zs room matches 10 run fill 10 186 -17 18 186 -13 minecraft:deepslate
execute if score #zs room matches 10 run fill 10 187 -17 18 188 -13 minecraft:lava
execute if score #zs room matches 10 run fill 10 189 -17 18 201 -13 minecraft:air
execute if score #zs room matches 10 positioned 15 201 -18 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 10 positioned 18 201 -9 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 10 positioned 3 202 -10 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned 15 201 -37 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 10 positioned 9 202 -7 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -6 201 -33 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 10 positioned 13 201 -8 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 10 positioned -15 201 -32 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned 15 201 -25 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned 11 201 -25 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 10 positioned -1 201 -31 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned 15 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 9 202 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 17 201 -30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 17 201 -36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 2 202 -6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 15 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -2 201 -36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 12 201 -33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock 1 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 18 203 -8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 18 203 -11 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 1 203 -2 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock -16 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock 1 203 -18 minecraft:wall_torch[facing=east]
return 11
