# 구역 건설 (normal12_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -19 -7 200 -18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -20 -20 208 -17 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 205 -4 -20 206 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 208 -15 -20 210 -14 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 203 -10 -20 206 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 201 -17 -1 203 -12 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 201 -12 -1 202 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -20 -8 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 201 -20 -17 201 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -13 202 -20 -10 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -10 202 -1 -10 203 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -9 206 -1 -7 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -8 208 -1 -5 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -16 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -18 -15 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -15 -11 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -19 -11 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -19 -11 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -18 -11 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -18 -11 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -17 -11 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -13 202 -17 -11 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill -8 186 -20 -1 199 -16 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 186 -19 -2 186 -17 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 187 -19 -2 188 -17 minecraft:lava
execute if score #zs room matches 3 run fill -7 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -16 201 -7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned -4 201 -7 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -18 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -6 201 -13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -4 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -19 203 -19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -19 203 -4 minecraft:wall_torch[facing=east]
return 4
