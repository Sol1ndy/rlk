# 구역 건설 (normal17_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 16 -15 200 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 5 -20 202 8 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 10 -20 210 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 2 -20 208 7 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 202 15 -1 202 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 202 4 -1 204 8 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 203 15 -1 205 18 minecraft:andesite
execute if score #zs room matches 2 run fill -16 206 0 -11 208 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -19 202 0 -16 204 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -11 210 0 -11 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 201 0 -12 202 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill -18 204 0 -18 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill -5 210 0 -2 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -16 202 19 -13 203 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 206 19 -12 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 208 19 -15 208 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 208 19 -14 210 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -19 201 1 -19 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 1 -10 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 5 -18 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 5 -11 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 6 -15 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 16 -2 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 17 -5 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 1 -12 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 1 -12 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 3 -17 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 3 -17 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 3 -12 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 3 -12 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 5 -15 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 5 -15 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 17 -2 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 17 -2 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 18 -4 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 18 -4 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 18 -2 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 203 18 -2 203 18 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 3 -15 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 208 3 -15 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 3 -16 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -16 208 3 -16 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 4 -15 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -15 208 4 -15 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned -10 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -7 201 5 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -17 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -16 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -12 203 3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -14 203 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -8 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -19 203 17 minecraft:wall_torch[facing=east]
return 3
