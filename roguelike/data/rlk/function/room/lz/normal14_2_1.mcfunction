# 구역 건설 (normal14_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -9 -15 200 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 200 -15 -17 200 -13 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 200 -15 -4 200 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 208 -14 -20 209 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -8 -20 209 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -8 -20 209 -4 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -11 -20 204 -9 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 207 -8 -20 210 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -11 -1 205 -7 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 208 -19 -1 210 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 -16 -1 208 -13 minecraft:andesite
execute if score #zs room matches 2 run fill -15 203 -20 -10 206 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -12 202 -20 -7 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -7 201 -20 -4 202 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -5 204 -20 -1 205 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -6 209 -20 -4 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 209 -20 -5 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 206 -1 -12 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -10 203 -1 -6 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -6 206 -1 -4 209 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 207 -1 -16 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 207 -1 -14 209 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -5 208 -1 -4 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -5 -7 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -4 -9 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -4 -7 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -8 202 -4 -7 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -3 -9 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 -3 -9 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -3 -3 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -3 -3 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -2 -4 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -2 -4 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -3 -14 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -17 207 -3 -14 207 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -20 186 -20 -16 199 -8 minecraft:deepslate
execute if score #zs room matches 3 run fill -19 186 -19 -17 186 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill -19 187 -19 -17 188 -9 minecraft:lava
execute if score #zs room matches 3 run fill -19 189 -19 -17 201 -9 minecraft:air
execute if score #zs room matches 3 positioned -12 201 -5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned -6 203 -2 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -2 202 -4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -10 201 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -2 202 -4 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned -11 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -17 201 -7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -19 203 -8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -2 203 -17 minecraft:wall_torch[facing=west]
return 4
