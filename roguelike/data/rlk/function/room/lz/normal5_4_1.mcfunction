# 구역 건설 (normal5_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -25 -8 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -16 200 -24 -13 200 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 200 -26 -14 200 -24 minecraft:gravel
execute if score #zs room matches 2 run fill -20 201 -38 -20 202 -33 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 209 -35 -20 210 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -31 -20 210 -30 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 202 -35 -20 204 -34 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 201 -32 -20 203 -27 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 206 -26 -1 208 -26 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 209 -31 -1 210 -28 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 209 -25 -1 210 -22 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 207 -37 -1 208 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 -27 -1 208 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 -22 -1 205 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -7 202 -40 -6 202 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -18 207 -40 -15 208 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -18 204 -40 -17 206 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 201 -40 -20 201 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -3 210 -40 -2 210 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -40 -17 208 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 203 -21 -13 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 203 -21 -6 205 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -10 204 -21 -9 206 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -14 206 -21 -12 208 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 208 -21 -12 210 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -19 209 -21 -14 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -39 -19 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -39 -8 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -35 -10 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -34 -15 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -31 -19 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -30 -16 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -39 -10 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -39 -10 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -36 -18 202 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -36 -10 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -36 -10 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -35 -15 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -35 -15 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -34 -19 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -34 -19 202 -32 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -34 -16 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 -34 -16 202 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -24 -19 207 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 208 -24 -19 208 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -36 -16 207 -35 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 -36 -16 208 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -25 -19 207 -25 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -25 -19 208 -25 minecraft:tuff
execute if score #zs room matches 2 positioned -11 203 -39 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -9 202 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -8 201 -22 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -7 201 -23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -19 203 -29 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 204 -31 minecraft:wall_torch[facing=east]
return 3
