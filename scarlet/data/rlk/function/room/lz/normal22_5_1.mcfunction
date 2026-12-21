# 구역 건설 (normal22_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 4 -12 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -14 200 1 -12 200 3 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 200 4 -16 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 202 3 -20 205 4 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 202 0 -20 204 3 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 0 -20 210 1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 209 14 -20 210 16 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 203 16 -1 206 17 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 0 -1 210 4 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 209 3 -1 210 4 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 17 -1 210 17 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 201 7 -1 202 9 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 208 10 -1 210 15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -15 209 0 -12 209 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -5 209 0 -2 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 208 0 -4 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill -4 208 19 -1 209 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -10 204 19 -7 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 202 19 -5 205 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 5 -2 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 6 -5 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 14 -2 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 15 -2 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 16 -13 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 7 -2 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 7 -2 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 14 -4 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 14 -4 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 15 -5 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 15 -5 202 15 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 15 -3 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 15 -3 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 16 -6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 202 16 -6 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 16 -2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 202 16 -2 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 17 -11 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 202 17 -11 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 16 -5 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 203 16 -5 203 18 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 17 -6 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -10 203 17 -6 203 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 17 -4 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 203 17 -4 203 18 minecraft:tuff
execute if score #zs room matches 2 positioned -5 203 15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -3 203 9 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -17 201 8 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -16 201 13 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -17 201 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -5 202 14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -6 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -12 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -4 206 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -19 203 10 minecraft:wall_torch[facing=east]
return 3
