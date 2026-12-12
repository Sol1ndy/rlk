# 구역 건설 (normal12_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 4 -14 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 5 -20 206 6 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 209 8 -20 210 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 11 -20 210 13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 14 -1 202 19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 8 -1 208 13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 204 8 -1 206 12 minecraft:andesite
execute if score #zs room matches 2 run fill -1 202 8 -1 203 12 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 15 -1 202 16 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -18 208 0 -15 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -11 204 0 -7 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -19 204 0 -15 204 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 206 0 -13 208 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 203 0 -3 203 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -14 204 0 -11 207 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -10 208 19 -5 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -6 203 19 -2 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -6 203 19 -3 205 19 minecraft:tuff
execute if score #zs room matches 2 run fill -3 202 19 -3 203 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -17 203 19 -15 206 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 7 -2 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 8 -5 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 9 -18 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 10 -19 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 10 -15 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 11 -15 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 12 -15 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 14 -2 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 15 -14 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 16 -15 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 17 -16 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 18 -17 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 8 -2 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 8 -2 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 11 -17 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 11 -17 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 12 -16 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 12 -16 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 15 -15 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 15 -15 202 15 minecraft:tuff
execute if score #zs room matches 2 positioned -19 201 6 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -12 201 5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -15 202 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -7 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -2 205 11 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -16 204 18 minecraft:wall_torch[facing=north]
return 3
