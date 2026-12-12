# 구역 건설 (normal23_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 14 -7 200 15 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 200 17 -12 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 205 16 -20 207 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 202 11 -20 204 16 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 203 14 -20 206 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 14 -1 210 14 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 205 4 -1 207 4 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 209 8 -1 209 8 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 201 2 -1 203 6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 9 -1 203 14 minecraft:andesite
execute if score #zs room matches 2 run fill -8 210 0 -5 210 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -16 201 0 -11 202 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 203 0 -20 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -16 207 0 -12 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill -5 208 0 -1 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -15 203 19 -12 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill -9 204 19 -8 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill -3 210 19 -1 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 8 -17 205 9 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 206 8 -17 206 9 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 8 -19 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -19 206 8 -19 206 10 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 10 -17 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -18 206 10 -17 206 10 minecraft:tuff
execute if score #zs room matches 2 positioned -5 201 18 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -19 201 1 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -4 201 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -13 201 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -8 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -14 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -16 203 18 minecraft:wall_torch[facing=north]
return 3
