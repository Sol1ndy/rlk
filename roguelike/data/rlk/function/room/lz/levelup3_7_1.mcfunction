# 구역 건설 (levelup3_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -32 -8 200 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 200 -27 -18 200 -26 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 200 -34 -10 200 -31 minecraft:gravel
execute if score #zs room matches 2 run fill -13 200 -30 -10 200 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 -34 -20 203 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -30 -20 210 -26 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 207 -37 -20 210 -35 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 205 -24 -20 205 -22 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 -33 -20 207 -30 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 209 -40 -1 209 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -1 202 -36 -1 202 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -32 -1 210 -27 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 202 -37 -1 204 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 208 -40 -2 209 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -8 209 -40 -5 209 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 203 -40 -4 205 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -7 209 -40 -3 210 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -10 202 -40 -9 202 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -19 208 -21 -18 208 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill -18 207 -21 -15 208 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -17 204 -21 -12 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -10 207 -21 -7 209 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -26 -4 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -25 -6 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -25 -4 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -24 -15 201 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -23 -16 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -25 -5 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -25 -5 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -24 -6 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -24 -6 202 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -23 -14 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -23 -14 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -23 -6 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -23 -6 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -23 -7 202 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 203 -23 -7 203 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -22 -7 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -7 203 -22 -7 203 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -22 -8 207 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill -13 208 -22 -8 208 -22 minecraft:tuff
execute if score #zs room matches 2 positioned -9 201 -37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -5 201 -36 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -5 203 -25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -8 201 -26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -8 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -19 203 -33 minecraft:wall_torch[facing=east]
return 3
