# 구역 건설 (first0_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -4 200 16 -3 200 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 200 11 -2 200 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 200 3 -9 200 6 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 200 7 -7 200 9 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 13 -20 206 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 3 -20 202 3 minecraft:andesite
execute if score #zs room matches 2 run fill -20 205 5 -20 206 10 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 5 -20 210 8 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 17 -20 207 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 202 11 -20 203 15 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 201 6 -1 203 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 202 2 -1 204 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 2 -1 205 2 minecraft:deepslate
execute if score #zs room matches 2 run fill -16 207 0 -16 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 0 -1 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -15 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 210 0 -16 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 205 19 -14 206 19 minecraft:tuff
execute if score #zs room matches 2 run fill -16 204 19 -13 206 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -15 207 19 -12 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 205 19 -2 207 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -8 207 19 -7 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 4 -14 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 5 -17 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 5 -12 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 6 -19 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 6 -15 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 14 -18 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 14 -15 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 15 -18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 15 -18 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 16 -16 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 16 -16 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 14 -16 207 15 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 208 14 -16 208 15 minecraft:tuff
execute if score #zs room matches 2 positioned -10 201 3 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -5 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -12 201 16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -2 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -2 203 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -16 205 18 minecraft:wall_torch[facing=north]
return 3
