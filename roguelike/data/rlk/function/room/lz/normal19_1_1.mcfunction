# 구역 건설 (normal19_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -12 -6 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill -14 200 -19 -12 200 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 209 -9 -20 210 -9 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 204 -18 -20 205 -17 minecraft:andesite
execute if score #zs room matches 2 run fill -20 202 -18 -20 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -9 -20 210 -6 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 207 -11 -1 209 -11 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 208 -17 -1 210 -16 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 205 -10 -1 206 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 202 -14 -1 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -1 205 -12 -1 208 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 -14 -1 205 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 205 -20 -19 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 206 -20 -10 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 202 -20 -5 204 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -18 208 -20 -13 209 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -14 204 -20 -11 205 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -6 204 -20 -1 206 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -9 202 -1 -6 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -10 202 -1 -6 203 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -17 206 -1 -12 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -8 201 -19 -2 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -17 -2 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -15 -2 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -13 -2 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -10 -2 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -9 -4 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -8 -5 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -2 -2 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -9 -2 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 -9 -2 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -8 -3 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -8 -3 202 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -7 -4 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -7 -4 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 202 -3 -2 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 -8 -2 202 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 203 -8 -2 203 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -7 -3 202 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 203 -7 -3 203 -7 minecraft:tuff
execute if score #zs room matches 2 positioned -14 201 -16 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 2 positioned -4 203 -7 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -16 201 -5 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -14 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -16 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -19 203 -18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 203 -19 minecraft:wall_torch[facing=east]
return 3
