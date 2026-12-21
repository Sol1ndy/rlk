# 구역 건설 (normal8_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 39 215 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 215 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 214 -19 38 214 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 205 -16 31 205 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 203 -12 20 203 -9 minecraft:deepslate
execute if score #zs room matches 6 run fill 20 215 -9 20 215 -9 minecraft:tuff
execute if score #zs room matches 7 run fill 20 209 -13 20 211 -8 minecraft:iron_ore
execute if score #zs room matches 8 run fill 20 214 -15 20 215 -14 minecraft:andesite
execute if score #zs room matches 9 run fill 20 204 -16 20 205 -16 minecraft:cobblestone
execute if score #zs room matches 10 run fill 39 215 -12 39 215 -12 minecraft:andesite
execute if score #zs room matches 11 run fill 39 212 -4 39 212 -1 minecraft:andesite
execute if score #zs room matches 11 run fill 39 214 -16 39 215 -15 minecraft:tuff
execute if score #zs room matches 11 run fill 39 215 -9 39 215 -5 minecraft:tuff
execute if score #zs room matches 11 run fill 39 208 -18 39 208 -16 minecraft:andesite
execute if score #zs room matches 11 run fill 22 203 -20 24 203 -20 minecraft:spruce_planks
execute if score #zs room matches 11 run fill 20 207 -20 23 209 -20 minecraft:copper_ore
execute if score #zs room matches 11 run fill 28 203 -20 29 204 -20 minecraft:spruce_planks
execute if score #zs room matches 11 run fill 33 210 -20 36 211 -20 minecraft:spruce_planks
execute if score #zs room matches 11 run fill 33 209 -20 36 209 -20 minecraft:spruce_planks
execute if score #zs room matches 11 run fill 23 215 -1 26 215 -1 minecraft:coal_ore
execute if score #zs room matches 11 run fill 33 201 -1 34 204 -1 minecraft:cobblestone
execute if score #zs room matches 11 run fill 20 210 -1 24 210 -1 minecraft:iron_ore
execute if score #zs room matches 11 run fill 21 201 -19 31 204 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill 21 205 -19 31 205 -13 minecraft:tuff
execute if score #zs room matches 11 run fill 35 201 -19 38 204 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill 35 205 -19 38 205 -5 minecraft:tuff
execute if score #zs room matches 11 run fill 32 201 -18 34 204 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 32 205 -18 34 205 -6 minecraft:tuff
execute if score #zs room matches 12 run fill 21 201 -12 21 204 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 21 205 -12 21 205 -12 minecraft:tuff
execute if score #zs room matches 12 run fill 23 201 -12 31 204 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 23 205 -12 31 205 -7 minecraft:tuff
execute if score #zs room matches 12 run fill 26 201 -6 31 204 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 26 205 -6 31 205 -6 minecraft:tuff
execute if score #zs room matches 12 run fill 30 201 -5 31 204 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 30 205 -5 31 205 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 34 201 -5 34 204 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 34 205 -5 34 205 -5 minecraft:tuff
execute if score #zs room matches 12 run fill 29 201 -4 29 204 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 29 205 -4 29 205 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 28 201 -2 28 204 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 28 205 -2 28 205 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 22 201 -12 22 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 22 206 -12 22 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 21 201 -11 21 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 21 206 -11 21 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 23 201 -6 25 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 23 206 -6 25 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 26 201 -5 29 205 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 26 206 -5 29 206 -5 minecraft:tuff
execute if score #zs room matches 12 run fill 32 201 -5 33 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 32 206 -5 33 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 26 201 -4 28 205 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 26 206 -4 28 206 -3 minecraft:tuff
execute if score #zs room matches 12 run fill 34 201 -4 38 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 34 206 -4 38 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 26 201 -2 27 205 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 12 run fill 26 206 -2 27 206 -2 minecraft:tuff
execute if score #zs room matches 12 run fill 32 201 -19 32 210 -19 minecraft:deepslate
execute if score #zs room matches 12 run fill 32 211 -19 32 211 -19 minecraft:tuff
execute if score #zs room matches 12 run fill 33 201 -19 34 210 -19 minecraft:stone
execute if score #zs room matches 12 run fill 33 211 -19 34 211 -19 minecraft:tuff
execute if score #zs room matches 12 positioned 24 207 -2 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 12 positioned 28 206 -16 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 12 positioned 29 206 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 12 positioned 33 206 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 12 run setblock 21 208 -13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 12 run setblock 21 209 -4 minecraft:wall_torch[facing=east]
return 13
