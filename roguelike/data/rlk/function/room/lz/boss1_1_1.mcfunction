# 구역 건설 (boss1_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 8 -5 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill -16 200 16 -12 200 17 minecraft:gravel
execute if score #zs room matches 2 run fill -20 206 12 -20 207 15 minecraft:andesite
execute if score #zs room matches 2 run fill -20 205 1 -20 205 3 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 0 -20 207 1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 202 16 -20 205 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 208 12 -20 210 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 8 -1 205 12 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 204 5 -1 204 5 minecraft:andesite
execute if score #zs room matches 2 run fill -1 202 7 -1 202 12 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 17 -1 209 17 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 0 -9 202 0 minecraft:andesite
execute if score #zs room matches 2 run fill -12 210 0 -10 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 204 0 -20 207 0 minecraft:tuff
execute if score #zs room matches 2 run fill -14 207 0 -13 209 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 203 0 -17 203 0 minecraft:tuff
execute if score #zs room matches 2 run fill -5 204 19 -4 204 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -18 206 19 -13 209 19 minecraft:tuff
execute if score #zs room matches 2 run fill -15 207 19 -10 208 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -13 210 19 -11 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 6 -18 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 7 -16 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 9 -15 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 14 -16 207 14 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 208 14 -16 208 14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 13 -16 207 13 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 13 -16 208 13 minecraft:tuff
execute if score #zs room matches 2 positioned -17 202 8 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned -10 201 10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -19 202 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -4 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -7 203 18 minecraft:wall_torch[facing=north]
return 3
