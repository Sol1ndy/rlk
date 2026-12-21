# 구역 건설 (levelup2_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -27 -5 200 -25 minecraft:gravel
execute if score #zs room matches 2 run fill -13 200 -31 -11 200 -28 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -31 -20 202 -27 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 206 -39 -20 208 -39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -30 -20 210 -28 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 206 -34 -1 208 -33 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 208 -31 -1 209 -26 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -36 -1 204 -33 minecraft:coal_ore
execute if score #zs room matches 2 run fill -11 209 -40 -11 210 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -40 -15 202 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -12 203 -40 -11 205 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -16 202 -21 -13 202 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 208 -21 -15 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -10 202 -21 -10 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 203 -21 -12 206 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:stone
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:tuff
execute if score #zs room matches 2 positioned -5 203 -22 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -12 201 -39 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -10 201 -35 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -19 201 -33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -12 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -13 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -19 204 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -10 203 -39 minecraft:wall_torch[facing=south]
return 3
