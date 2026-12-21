# 구역 건설 (normal4_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -16 -2 200 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 -18 -20 205 -17 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -6 -20 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -15 -20 210 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -15 -1 204 -12 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -8 -1 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 -7 -1 203 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 -17 -1 203 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 -10 -1 207 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 201 -20 -15 202 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -2 202 -20 -1 204 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -11 201 -20 -8 201 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 207 -20 -2 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -18 204 -20 -15 206 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -7 210 -1 -3 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -13 201 -1 -10 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -6 202 -4 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned -12 201 -16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -12 201 -5 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -3 201 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -17 201 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -3 201 -13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -16 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -8 204 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -10 203 -2 minecraft:wall_torch[facing=north]
return 3
