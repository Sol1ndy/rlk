# 구역 건설 (normal24_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -32 -7 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -18 200 -39 -17 200 -38 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 205 -35 -20 207 -33 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 205 -39 -20 205 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -31 -20 210 -28 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 207 -40 -20 207 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -28 -20 210 -28 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 203 -31 -20 204 -29 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -39 -1 204 -36 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -37 -1 208 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 208 -24 -1 209 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 -36 -1 204 -35 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 210 -40 -12 210 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -13 204 -40 -13 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 204 -40 -12 205 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -15 205 -21 -12 205 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 201 -21 -5 202 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -8 208 -21 -3 210 -21 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -11 202 -21 -10 203 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -39 -7 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -35 -6 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -34 -5 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -33 -2 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -39 -5 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -39 -5 202 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -38 -6 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -38 -6 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -35 -5 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -35 -5 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -34 -2 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -34 -2 202 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -39 -2 202 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 203 -39 -2 203 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -38 -5 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 203 -38 -5 203 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -37 -10 207 -37 minecraft:deepslate
execute if score #zs room matches 2 run fill -11 208 -37 -10 208 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -22 -7 207 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 208 -22 -7 208 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -36 -10 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -11 208 -36 -10 208 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -23 -2 207 -23 minecraft:stone
execute if score #zs room matches 2 run fill -7 208 -23 -2 208 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -22 -2 207 -22 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -22 -2 208 -22 minecraft:tuff
execute if score #zs room matches 2 positioned -4 201 -31 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -17 201 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -10 201 -22 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -15 201 -24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -12 201 -22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -7 202 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -13 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -2 205 -34 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 206 -35 minecraft:wall_torch[facing=west]
return 3
