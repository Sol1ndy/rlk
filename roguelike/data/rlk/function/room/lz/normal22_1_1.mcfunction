# 구역 건설 (normal22_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -6 -8 200 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 200 -17 -15 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -12 200 -15 -11 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 -20 -20 204 -18 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -15 -20 208 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -17 -20 203 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -20 -20 210 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -7 -1 206 -5 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 209 -15 -1 209 -10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 205 -9 -1 206 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 203 -4 -1 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 206 -20 -14 209 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -19 206 -20 -16 207 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -15 210 -20 -10 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 209 -1 -11 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -1 -16 202 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -5 204 -1 -4 205 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -8 203 -1 -4 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -1 -15 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 205 -1 -19 208 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -12 -3 201 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -11 -2 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -10 -5 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -3 -2 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -10 -3 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -10 -3 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -9 -2 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 202 -9 -2 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -6 -2 207 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill -2 208 -6 -2 208 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -4 -2 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -2 208 -4 -2 208 -4 minecraft:tuff
execute if score #zs room matches 2 positioned -4 201 -16 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -3 203 -9 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -5 201 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -15 201 -6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -15 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -2 203 -12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -19 203 -19 minecraft:wall_torch[facing=east]
return 3
