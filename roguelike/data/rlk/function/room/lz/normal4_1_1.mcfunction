# 구역 건설 (normal4_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 16 -15 200 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 7 -20 206 11 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 202 13 -20 205 14 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 203 13 -20 204 16 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 209 1 -20 210 2 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 12 -1 210 12 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 205 1 -1 208 1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 209 6 -1 210 11 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 201 9 -1 203 10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -16 210 0 -13 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 209 0 -7 209 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 204 0 -5 204 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 205 19 -10 207 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -11 203 19 -7 203 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 203 19 -4 205 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -15 210 19 -13 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -8 201 1 -7 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 2 -7 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 3 -6 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 3 -2 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 4 -8 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 4 -3 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 12 -3 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 1 -2 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 1 -2 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 3 -3 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 3 -3 202 3 minecraft:tuff
execute if score #zs room matches 2 positioned -17 201 18 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -3 201 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -10 201 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -3 202 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -3 202 8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -2 204 8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -6 203 18 minecraft:wall_torch[facing=north]
return 3
