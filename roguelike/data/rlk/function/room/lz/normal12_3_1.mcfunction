# 구역 건설 (normal12_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -32 200 -19 -30 200 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -36 200 -10 -34 200 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill -31 200 -19 -29 200 -18 minecraft:cobblestone
execute if score #zs room matches 3 run fill -32 200 -14 -30 200 -11 minecraft:deepslate
execute if score #zs room matches 3 run fill -31 200 -35 -28 200 -33 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 209 -33 -40 210 -29 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 201 -32 -40 203 -31 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 202 -38 -40 202 -38 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 202 -32 -21 203 -28 minecraft:coal_ore
execute if score #zs room matches 3 run fill -21 201 -34 -21 201 -30 minecraft:iron_ore
execute if score #zs room matches 3 run fill -21 201 -24 -21 202 -24 minecraft:tuff
execute if score #zs room matches 3 run fill -21 203 -27 -21 203 -24 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 208 -40 -37 210 -40 minecraft:copper_ore
execute if score #zs room matches 3 run fill -32 205 -40 -30 205 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 209 -17 -40 210 -12 minecraft:coal_ore
execute if score #zs room matches 3 run fill -40 202 -10 -40 202 -8 minecraft:copper_ore
execute if score #zs room matches 3 run fill -40 204 -11 -40 205 -10 minecraft:iron_ore
execute if score #zs room matches 3 run fill -40 204 -9 -40 207 -6 minecraft:copper_ore
execute if score #zs room matches 3 run fill -40 208 -7 -40 208 -5 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 201 -12 -21 202 -7 minecraft:andesite
execute if score #zs room matches 3 run fill -21 205 -15 -21 207 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 204 -10 -21 206 -6 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 204 -14 -21 205 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 206 -9 -21 209 -8 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -21 207 -11 -21 207 -7 minecraft:coal_ore
execute if score #zs room matches 3 run fill -36 206 -1 -32 207 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -26 205 -1 -22 205 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -34 210 -1 -30 210 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -38 209 -1 -38 210 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -38 201 -27 -34 201 -26 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -26 -39 201 -26 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 -26 -32 201 -25 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 -25 -34 201 -25 minecraft:tuff
execute if score #zs room matches 3 run fill -35 201 -24 -35 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -25 201 -24 -23 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -22 201 -23 -22 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -19 -39 201 -18 minecraft:tuff
execute if score #zs room matches 3 run fill -38 201 -18 -36 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -27 201 -15 -27 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 -25 -35 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -36 202 -25 -35 202 -25 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 -24 -36 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -36 202 -24 -36 202 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -21 -37 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -39 202 -21 -37 202 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -38 201 -19 -37 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -38 202 -19 -37 202 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -26 201 -28 -25 205 -28 minecraft:deepslate
execute if score #zs room matches 3 run fill -26 206 -28 -25 206 -28 minecraft:tuff
execute if score #zs room matches 3 run fill -26 201 -29 -25 205 -29 minecraft:stone
execute if score #zs room matches 3 run fill -26 206 -29 -25 206 -29 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -22 -37 207 -22 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 208 -22 -37 208 -22 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -25 -37 207 -23 minecraft:stone
execute if score #zs room matches 4 run fill -39 208 -25 -37 208 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -30 186 -40 -21 199 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 186 -34 -21 199 -32 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 186 -39 -22 186 -34 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 187 -39 -22 188 -34 minecraft:lava
execute if score #zs room matches 5 run fill -29 189 -39 -22 201 -34 minecraft:air
execute if score #zs room matches 5 run fill -28 186 -33 -22 186 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill -28 187 -33 -22 188 -33 minecraft:lava
execute if score #zs room matches 5 run fill -28 189 -33 -22 201 -33 minecraft:air
execute if score #zs room matches 5 positioned -27 201 -10 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 5 positioned -36 201 -30 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -31 201 -29 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -39 201 -6 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned -23 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -25 202 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -36 203 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -37 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -34 201 -4 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 run setblock -39 203 -30 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 -31 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 -27 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 -3 minecraft:wall_torch[facing=east]
return 6
