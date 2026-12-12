# 구역 건설 (normal18_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 2 -10 200 3 minecraft:gravel
execute if score #zs room matches 2 run fill -7 200 13 -4 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 206 0 -20 209 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 207 0 -20 207 2 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 204 10 -20 204 11 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 209 8 -20 210 13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 9 -1 209 12 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 202 12 -1 203 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 202 6 -1 205 7 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 207 2 -1 207 6 minecraft:andesite
execute if score #zs room matches 2 run fill -1 204 9 -1 206 14 minecraft:tuff
execute if score #zs room matches 2 run fill -7 210 0 -2 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 0 -3 201 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill -10 210 0 -6 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -11 204 0 -8 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 208 0 -10 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 206 0 -5 207 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill -16 206 19 -12 206 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -6 210 19 -2 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -4 202 19 -3 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -17 203 19 -15 205 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -13 210 19 -12 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -5 208 19 -2 209 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:tuff
execute if score #zs room matches 2 positioned -11 201 16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -16 201 10 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -18 202 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -18 201 3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -14 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -16 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -2 203 2 minecraft:wall_torch[facing=west]
return 3
