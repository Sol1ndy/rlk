# 구역 건설 (boss5_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 11 -6 200 13 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 200 14 -10 200 17 minecraft:gravel
execute if score #zs room matches 2 run fill -20 206 15 -20 207 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 8 -20 204 11 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 202 12 -20 202 15 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 11 -20 203 16 minecraft:andesite
execute if score #zs room matches 2 run fill -20 202 7 -20 203 12 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 205 17 -20 207 18 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 18 -1 208 18 minecraft:tuff
execute if score #zs room matches 2 run fill -1 205 5 -1 205 8 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 208 13 -1 210 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 3 -1 208 7 minecraft:andesite
execute if score #zs room matches 2 run fill -11 210 0 -6 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -11 205 0 -11 207 0 minecraft:tuff
execute if score #zs room matches 2 run fill -3 207 0 -1 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 204 0 -19 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill -11 210 0 -6 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -5 202 0 -2 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 203 19 -17 206 19 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 19 -2 204 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -5 208 19 -4 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill -19 203 19 -18 203 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 11 -2 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 12 -5 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 15 -6 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 17 -5 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 18 -2 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 13 -2 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 13 -2 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 15 -5 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 15 -5 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 6 -2 205 7 minecraft:deepslate
execute if score #zs room matches 2 run fill -3 206 6 -2 206 7 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 3 -2 205 5 minecraft:stone
execute if score #zs room matches 2 run fill -3 206 3 -2 206 5 minecraft:tuff
execute if score #zs room matches 2 positioned -14 201 3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -8 201 5 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -13 201 10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -3 201 8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -3 201 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -14 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -8 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -19 203 1 minecraft:wall_torch[facing=south]
return 3
