# 구역 건설 (boss3_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -3 200 -8 -2 200 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 200 -11 -10 200 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -14 -20 206 -13 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 -20 -20 208 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -20 -20 206 -17 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 208 -20 -1 209 -16 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 206 -11 -1 209 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -17 -1 208 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 -11 -1 207 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -6 -1 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 -4 -1 210 -4 minecraft:iron_ore
execute if score #zs room matches 2 run fill -12 208 -20 -11 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 207 -20 -6 207 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -5 203 -20 -1 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 207 -20 -14 208 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -2 206 -20 -1 206 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -18 207 -1 -15 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -1 -8 209 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -13 203 -1 -12 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 209 -1 -17 210 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -12 202 -1 -10 203 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 204 -1 -12 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:tuff
execute if score #zs room matches 2 positioned -19 202 -19 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -8 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -13 201 -19 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -8 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -16 203 -19 minecraft:wall_torch[facing=south]
return 3
