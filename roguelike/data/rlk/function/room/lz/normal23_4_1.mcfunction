# 구역 건설 (normal23_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -35 200 -26 -34 200 -23 minecraft:deepslate
execute if score #zs room matches 2 run fill -36 200 -34 -35 200 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill -34 200 -36 -31 200 -34 minecraft:gravel
execute if score #zs room matches 2 run fill -35 200 -35 -34 200 -34 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 207 -39 -40 209 -38 minecraft:andesite
execute if score #zs room matches 2 run fill -40 201 -38 -40 203 -38 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 202 -39 -40 203 -38 minecraft:andesite
execute if score #zs room matches 2 run fill -40 208 -32 -40 210 -28 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 207 -32 -40 208 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -30 -40 210 -27 minecraft:copper_ore
execute if score #zs room matches 2 run fill -21 208 -30 -21 210 -28 minecraft:iron_ore
execute if score #zs room matches 2 run fill -21 203 -35 -21 205 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 210 -25 -21 210 -23 minecraft:copper_ore
execute if score #zs room matches 2 run fill -26 205 -40 -25 206 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -38 203 -40 -36 203 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -25 207 -40 -24 207 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -34 205 -40 -32 205 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -38 204 -21 -35 204 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -27 204 -21 -22 205 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -26 201 -21 -21 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -34 209 -21 -33 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -24 201 -36 -23 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -35 -22 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 -34 -25 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 -26 -24 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -24 -22 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 -23 -23 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 -34 -23 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -24 202 -34 -23 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -33 -22 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -22 202 -33 -22 202 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 -26 -23 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -23 202 -26 -23 202 -24 minecraft:tuff
execute if score #zs room matches 2 positioned -24 201 -37 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned -24 203 -29 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned -25 202 -33 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -33 201 -24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -36 201 -32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -29 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -37 201 -27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -39 203 -28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -22 205 -25 minecraft:wall_torch[facing=west]
return 3
