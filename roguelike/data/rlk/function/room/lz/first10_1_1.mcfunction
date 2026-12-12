# 구역 건설 (first10_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 14 200 -18 15 200 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 200 -14 11 200 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 -9 0 208 -8 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 206 -9 0 207 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 0 202 -10 0 205 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 -15 0 208 -15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 204 -6 19 206 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 -12 19 208 -11 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 204 -5 19 204 -3 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 203 -1 19 205 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -1 19 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 3 207 -20 7 209 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 5 209 -20 7 210 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 4 207 -20 9 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 8 201 -20 10 202 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 13 206 -20 16 208 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 17 209 -20 18 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 2 202 -1 7 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 205 -1 14 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 8 201 -1 12 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 12 201 -5 13 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 -4 11 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 -4 18 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -3 12 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -3 18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 13 202 -3 18 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -19 16 205 -19 minecraft:deepslate
execute if score #zs room matches 2 run fill 15 206 -19 16 206 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -19 14 205 -19 minecraft:stone
execute if score #zs room matches 2 run fill 13 206 -19 14 206 -19 minecraft:tuff
execute if score #zs room matches 2 positioned 14 202 -4 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 13 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 15 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 7 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 18 205 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 1 203 -3 minecraft:wall_torch[facing=east]
return 3
