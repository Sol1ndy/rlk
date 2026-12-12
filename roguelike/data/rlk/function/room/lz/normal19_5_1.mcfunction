# 구역 건설 (normal19_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -6 200 15 -5 200 16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -34 200 11 -32 200 14 minecraft:gravel
execute if score #zs room matches 3 run fill -40 209 10 -40 210 13 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 205 9 -40 207 13 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 204 12 -40 207 16 minecraft:iron_ore
execute if score #zs room matches 3 run fill -40 202 12 -40 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill -30 205 0 -30 208 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -37 203 0 -36 204 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 204 0 -28 204 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -37 201 0 -34 201 0 minecraft:andesite
execute if score #zs room matches 3 run fill -40 203 0 -35 204 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -28 202 0 -23 202 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -30 209 19 -26 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -35 204 19 -30 207 19 minecraft:tuff
execute if score #zs room matches 3 run fill -33 203 19 -28 204 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -1 207 8 -1 210 9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 210 0 -1 210 5 minecraft:coal_ore
execute if score #zs room matches 3 run fill -1 206 14 -1 209 15 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -18 207 0 -16 210 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -7 210 0 -4 210 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 206 0 -2 206 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -15 207 19 -14 208 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -19 206 19 -14 206 19 minecraft:andesite
execute if score #zs room matches 3 run fill -10 205 19 -10 207 19 minecraft:andesite
execute if score #zs room matches 3 run fill -20 206 19 -18 207 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -11 208 19 -8 210 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -27 201 1 -26 201 2 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 1 -17 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -25 201 2 -25 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 2 -2 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -26 201 3 -26 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill -24 201 4 -24 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 4 -18 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -23 201 5 -19 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 6 -5 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 8 -2 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 14 -15 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -22 201 15 -16 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -14 201 15 -14 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -22 201 16 -22 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -25 201 1 -18 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -25 202 1 -18 202 1 minecraft:tuff
execute if score #zs room matches 3 run fill -24 201 2 -18 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -24 202 2 -18 202 3 minecraft:tuff
execute if score #zs room matches 3 run fill -23 201 4 -19 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -23 202 4 -19 202 4 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 16 -15 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -21 202 16 -15 202 18 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 7 -31 206 8 minecraft:stone
execute if score #zs room matches 3 run fill -32 207 7 -31 207 8 minecraft:tuff
execute if score #zs room matches 3 run fill -12 186 9 -4 199 15 minecraft:deepslate
execute if score #zs room matches 4 run fill -30 186 11 -25 199 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -11 186 10 -5 186 14 minecraft:deepslate
execute if score #zs room matches 5 run fill -11 187 10 -5 188 14 minecraft:lava
execute if score #zs room matches 5 run fill -11 189 10 -5 201 14 minecraft:air
execute if score #zs room matches 5 run fill -29 186 12 -26 186 18 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 187 12 -26 188 18 minecraft:lava
execute if score #zs room matches 5 run fill -29 189 12 -26 201 18 minecraft:air
execute if score #zs room matches 5 positioned -20 203 4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -31 201 3 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned -35 201 13 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -15 201 9 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -5 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -25 201 11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -21 201 7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -26 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -8 201 2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -27 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 run setblock -2 203 16 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -25 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -38 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -32 203 1 minecraft:wall_torch[facing=south]
return 6
