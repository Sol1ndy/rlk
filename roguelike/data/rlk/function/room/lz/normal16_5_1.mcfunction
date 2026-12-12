# 구역 건설 (normal16_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 11 -26 200 12 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 13 -40 210 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 208 3 -40 209 7 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 203 11 -40 203 11 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 201 1 -40 201 6 minecraft:andesite
execute if score #zs room matches 2 run fill -40 206 13 -40 208 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 8 -21 210 11 minecraft:coal_ore
execute if score #zs room matches 2 run fill -21 207 7 -21 209 9 minecraft:tuff
execute if score #zs room matches 2 run fill -21 210 6 -21 210 10 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 204 2 -21 205 7 minecraft:copper_ore
execute if score #zs room matches 2 run fill -21 201 11 -21 203 14 minecraft:deepslate
execute if score #zs room matches 2 run fill -25 208 0 -23 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -37 209 0 -33 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 0 -21 202 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -35 209 0 -32 210 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -31 208 19 -26 210 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -39 207 19 -36 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -38 203 19 -34 204 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -38 206 19 -35 206 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -33 201 1 -33 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 1 -26 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 2 -26 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 3 -27 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 5 -28 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 11 -35 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 12 -36 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 13 -37 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 14 -38 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 16 -26 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 1 -28 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -32 202 1 -28 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 2 -27 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -27 202 2 -27 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 15 -35 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -35 202 15 -35 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 16 -36 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 16 -36 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 16 -28 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -34 202 16 -28 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 18 -28 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -29 202 18 -28 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 18 -30 207 18 minecraft:stone
execute if score #zs room matches 2 run fill -35 208 18 -30 208 18 minecraft:tuff
execute if score #zs room matches 2 run fill -40 186 0 -35 199 7 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 186 1 -36 186 6 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 187 1 -36 188 6 minecraft:lava
execute if score #zs room matches 3 run fill -39 189 1 -36 201 6 minecraft:air
execute if score #zs room matches 3 positioned -32 202 15 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 3 positioned -39 201 9 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 3 positioned -35 202 14 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -34 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -22 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -28 203 17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock -29 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -22 203 15 minecraft:wall_torch[facing=west]
return 4
