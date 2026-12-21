# 구역 건설 (levelup2_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -48 200 -18 -46 200 -17 minecraft:gravel
execute if score #zs room matches 3 run fill -53 200 -1 -49 200 2 minecraft:gravel
execute if score #zs room matches 3 run fill -47 200 14 -44 200 15 minecraft:deepslate
execute if score #zs room matches 3 run fill -45 200 6 -44 200 9 minecraft:deepslate
execute if score #zs room matches 3 run fill -53 200 14 -51 200 17 minecraft:gravel
execute if score #zs room matches 3 run fill -51 200 11 -48 200 14 minecraft:gravel
execute if score #zs room matches 3 run fill -60 206 -17 -60 206 -16 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 204 -10 -60 205 -5 minecraft:coal_ore
execute if score #zs room matches 3 run fill -60 202 -17 -60 205 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -60 206 -20 -60 206 -16 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -41 210 -7 -41 210 -6 minecraft:andesite
execute if score #zs room matches 3 run fill -41 208 -1 -41 210 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 202 -8 -41 202 -8 minecraft:deepslate
execute if score #zs room matches 3 run fill -41 201 -16 -41 203 -12 minecraft:copper_ore
execute if score #zs room matches 3 run fill -56 208 -20 -53 209 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -56 205 -20 -55 205 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -45 210 -20 -41 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -60 209 10 -60 210 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 202 10 -60 204 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 5 -60 201 8 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 210 14 -60 210 17 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 207 7 -60 210 8 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 201 9 -41 202 14 minecraft:copper_ore
execute if score #zs room matches 3 run fill -41 210 10 -41 210 11 minecraft:iron_ore
execute if score #zs room matches 3 run fill -41 201 14 -41 202 18 minecraft:deepslate
execute if score #zs room matches 3 run fill -41 202 2 -41 203 6 minecraft:copper_ore
execute if score #zs room matches 3 run fill -41 206 3 -41 208 5 minecraft:deepslate
execute if score #zs room matches 3 run fill -41 210 1 -41 210 6 minecraft:andesite
execute if score #zs room matches 3 run fill -48 201 19 -46 202 19 minecraft:andesite
execute if score #zs room matches 3 run fill -51 209 19 -49 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -48 205 19 -43 208 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -55 201 19 -53 202 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -45 206 19 -43 208 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 3 run fill -46 201 -7 -42 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 -6 -47 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 -5 -46 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill -45 201 -4 -45 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -44 201 -1 -42 201 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 5 -52 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill -51 201 6 -50 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 7 -52 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill -56 201 13 -53 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 14 -57 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 -6 -42 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -46 202 -6 -42 202 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -45 201 -5 -45 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -45 202 -5 -45 202 -5 minecraft:tuff
execute if score #zs room matches 3 run fill -44 201 -4 -44 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -44 202 -4 -44 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -43 201 -2 -42 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -43 202 -2 -42 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 7 -58 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -59 202 7 -58 202 13 minecraft:tuff
execute if score #zs room matches 3 run fill -55 201 7 -53 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -55 202 7 -53 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 9 -56 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -57 202 9 -56 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 13 -57 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -57 202 13 -57 202 13 minecraft:tuff
execute if score #zs room matches 3 run fill -44 201 -5 -42 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -44 203 -5 -42 203 -5 minecraft:tuff
execute if score #zs room matches 3 run fill -43 201 -4 -42 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -43 203 -4 -42 203 -3 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 7 -56 207 8 minecraft:stone
execute if score #zs room matches 3 run fill -57 208 7 -56 208 8 minecraft:tuff
execute if score #zs room matches 3 run fill -53 186 -14 -41 199 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill -50 186 8 -41 199 12 minecraft:deepslate
execute if score #zs room matches 4 run fill -52 186 -13 -42 186 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill -52 187 -13 -42 188 -10 minecraft:lava
execute if score #zs room matches 6 run fill -52 189 -13 -42 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -49 186 9 -42 186 11 minecraft:deepslate
execute if score #zs room matches 6 run fill -49 187 9 -42 188 11 minecraft:lava
execute if score #zs room matches 6 run fill -49 189 9 -42 201 11 minecraft:air
execute if score #zs room matches 6 positioned -43 202 -7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -51 201 -14 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned -57 201 -3 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -54 203 11 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -59 201 -8 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -50 201 -9 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned -46 201 5 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -56 201 -10 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned -52 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -56 203 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -47 201 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -57 203 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -57 202 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -48 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -59 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock -42 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -42 203 7 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -55 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -59 203 -17 minecraft:wall_torch[facing=east]
return 7
