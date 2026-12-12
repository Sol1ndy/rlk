# 구역 건설 (normal24_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -7 -11 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 -18 -20 210 -17 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -4 -20 204 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 -8 -20 209 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 202 -4 -20 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 -9 -1 210 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 -8 -1 210 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -1 208 -6 -1 209 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 -8 -1 204 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 205 -20 -11 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 202 -20 -8 202 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -18 204 -20 -18 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 208 -20 -8 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 208 -20 -11 210 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -7 207 -20 -4 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -10 209 -1 -7 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -15 204 -1 -12 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -9 206 -1 -8 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -18 -3 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -17 -7 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -17 -2 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -16 -10 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -15 -5 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -19 -15 206 -19 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 207 -19 -15 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -19 -16 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -17 207 -19 -16 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -17 -5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -17 -5 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned -10 202 -16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -3 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -9 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -14 205 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -2 204 -4 minecraft:wall_torch[facing=west]
return 3
