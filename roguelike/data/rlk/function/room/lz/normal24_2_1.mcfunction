# 구역 건설 (normal24_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 -14 -24 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill -34 200 -11 -31 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill -40 209 -5 -40 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 -8 -40 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 -16 -40 207 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -40 202 -20 -40 202 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -40 204 -12 -40 207 -7 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 209 -13 -40 209 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -21 203 -15 -21 205 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 201 -7 -21 201 -3 minecraft:coal_ore
execute if score #zs room matches 2 run fill -21 210 -7 -21 210 -4 minecraft:coal_ore
execute if score #zs room matches 2 run fill -22 202 -20 -22 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -30 209 -20 -26 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -33 205 -20 -30 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -25 202 -20 -25 202 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -27 207 -1 -25 210 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -37 207 -1 -32 207 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -30 203 -1 -26 205 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -32 205 -1 -31 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -32 203 -1 -28 206 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -30 208 -1 -26 208 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -37 201 -19 -37 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -15 -36 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -8 -36 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 -19 -38 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -15 -37 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -15 -37 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -13 -38 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 -13 -38 202 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -9 -38 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 -9 -38 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -19 -39 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 203 -19 -39 203 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -15 -38 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 203 -15 -38 203 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -9 -39 207 -7 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -9 -39 208 -7 minecraft:tuff
execute if score #zs room matches 2 positioned -35 202 -14 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned -39 203 -13 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned -33 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -35 202 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -28 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -36 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -37 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -22 205 -18 minecraft:wall_torch[facing=west]
return 3
