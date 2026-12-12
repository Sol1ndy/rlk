# 구역 건설 (normal29_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -45 200 -14 -41 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -41 200 -18 -37 200 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill -52 200 -5 -51 200 -3 minecraft:gravel
execute if score #zs room matches 3 run fill -60 206 -8 -60 208 -3 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 205 -15 -60 207 -12 minecraft:tuff
execute if score #zs room matches 3 run fill -60 210 -13 -60 210 -8 minecraft:coal_ore
execute if score #zs room matches 3 run fill -60 201 -19 -60 201 -17 minecraft:andesite
execute if score #zs room matches 3 run fill -60 209 -9 -60 209 -5 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -51 202 -20 -46 202 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -44 202 -20 -42 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -55 204 -20 -54 206 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -45 202 -20 -41 202 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill -45 207 -1 -45 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -51 203 -1 -48 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -58 204 -1 -53 205 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -54 210 -1 -54 210 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -48 202 -1 -43 202 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -57 207 -1 -52 207 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -21 204 -6 -21 206 -2 minecraft:copper_ore
execute if score #zs room matches 3 run fill -21 201 -16 -21 204 -13 minecraft:andesite
execute if score #zs room matches 3 run fill -21 206 -20 -21 209 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -38 203 -20 -36 204 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -27 207 -20 -24 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -33 204 -20 -30 205 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -32 205 -20 -28 205 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -37 207 -20 -32 207 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -37 203 -20 -37 205 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -38 205 -1 -33 208 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -35 210 -1 -33 210 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -30 207 -1 -27 207 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -29 209 -1 -29 210 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -39 201 -1 -38 203 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -34 203 -1 -29 203 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -24 201 -18 -24 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -23 201 -17 -23 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 -14 -59 201 -4 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 -14 -27 201 -11 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 -10 -31 201 -10 minecraft:tuff
execute if score #zs room matches 3 run fill -28 201 -10 -27 201 -9 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 -9 -31 201 -9 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 -11 -46 205 -11 minecraft:deepslate
execute if score #zs room matches 3 run fill -47 206 -11 -46 206 -11 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -10 -46 205 -10 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -10 -46 206 -10 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -9 -47 205 -9 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -9 -47 206 -9 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 -10 -29 206 -9 minecraft:stone
execute if score #zs room matches 3 run fill -30 207 -10 -29 207 -9 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -19 -39 207 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 208 -19 -39 208 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 -2 -30 207 -2 minecraft:deepslate
execute if score #zs room matches 3 run fill -30 208 -2 -30 208 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -42 201 -19 -40 207 -19 minecraft:stone
execute if score #zs room matches 3 run fill -42 208 -19 -40 208 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 -2 -31 207 -2 minecraft:stone
execute if score #zs room matches 3 run fill -33 208 -2 -31 208 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -57 186 -20 -52 199 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill -57 186 -13 -52 199 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill -57 186 -7 -52 199 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -47 186 -5 -40 199 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -56 186 -19 -53 186 -16 minecraft:deepslate
execute if score #zs room matches 6 run fill -56 187 -19 -53 188 -16 minecraft:lava
execute if score #zs room matches 6 run fill -56 189 -19 -53 201 -16 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -12 -53 186 -10 minecraft:deepslate
execute if score #zs room matches 6 run fill -56 187 -12 -53 188 -10 minecraft:lava
execute if score #zs room matches 6 run fill -56 189 -12 -53 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -6 -53 186 -2 minecraft:deepslate
execute if score #zs room matches 6 run fill -56 187 -6 -53 188 -2 minecraft:lava
execute if score #zs room matches 6 run fill -56 189 -6 -53 201 -2 minecraft:air
execute if score #zs room matches 6 run fill -46 186 -4 -41 186 -2 minecraft:deepslate
execute if score #zs room matches 6 run fill -46 187 -4 -41 188 -2 minecraft:lava
execute if score #zs room matches 6 run fill -46 189 -4 -41 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -32 201 -7 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -37 201 -4 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -50 201 -7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -42 201 -5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -56 201 -15 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned -50 201 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -58 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -36 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -36 201 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -49 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -39 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -26 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 run setblock -43 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -59 204 -7 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -22 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -38 203 -19 minecraft:wall_torch[facing=south]
return 7
