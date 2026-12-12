# 구역 건설 (normal26_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -26 200 -35 -23 200 -33 minecraft:gravel
execute if score #zs room matches 2 run fill -25 200 -25 -24 200 -22 minecraft:gravel
execute if score #zs room matches 2 run fill -40 208 -24 -40 210 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -40 203 -37 -40 203 -32 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 206 -27 -40 206 -25 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 208 -35 -40 210 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -40 205 -29 -40 206 -24 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 202 -24 -21 202 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -21 207 -36 -21 210 -33 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 205 -27 -21 206 -27 minecraft:coal_ore
execute if score #zs room matches 2 run fill -21 210 -38 -21 210 -38 minecraft:andesite
execute if score #zs room matches 2 run fill -21 208 -34 -21 209 -29 minecraft:andesite
execute if score #zs room matches 2 run fill -21 206 -27 -21 206 -25 minecraft:deepslate
execute if score #zs room matches 2 run fill -23 202 -40 -22 204 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -39 202 -40 -37 203 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -38 205 -40 -37 205 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -30 203 -40 -27 204 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -24 204 -40 -24 207 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -32 201 -21 -31 203 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -25 206 -21 -21 208 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -26 206 -21 -25 208 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -37 203 -21 -34 205 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill -32 202 -21 -30 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -35 201 -21 -35 204 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -34 201 -39 -34 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 -39 -29 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 -39 -25 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 -37 -22 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -36 -30 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -35 -31 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -39 -30 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -33 202 -39 -30 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 -39 -23 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -24 202 -39 -23 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -22 202 -38 -22 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -37 -33 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -33 202 -37 -33 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -37 -30 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -30 202 -37 -30 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -39 -22 202 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -22 203 -39 -22 203 -39 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -29 -39 206 -27 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 207 -29 -39 207 -27 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -26 -39 206 -26 minecraft:stone
execute if score #zs room matches 3 run fill -39 207 -26 -39 207 -26 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 -37 -31 207 -36 minecraft:deepslate
execute if score #zs room matches 3 run fill -32 208 -37 -31 208 -36 minecraft:tuff
execute if score #zs room matches 3 run fill -40 186 -40 -36 199 -33 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 186 -39 -37 186 -34 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 187 -39 -37 188 -34 minecraft:lava
execute if score #zs room matches 3 run fill -39 189 -39 -37 201 -34 minecraft:air
execute if score #zs room matches 3 positioned -23 202 -37 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned -27 201 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned -37 201 -31 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned -32 201 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -30 201 -30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -36 201 -39 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -33 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -23 205 -39 minecraft:wall_torch[facing=south]
return 4
