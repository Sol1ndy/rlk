# 구역 건설 (normal16_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -19 200 15 -18 200 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 200 15 -14 200 16 minecraft:gravel
execute if score #zs room matches 2 run fill -7 200 11 -3 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill -17 200 4 -15 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 202 11 -20 202 13 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 201 12 -20 202 16 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 3 -20 210 8 minecraft:tuff
execute if score #zs room matches 2 run fill -1 205 3 -1 208 3 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 201 15 -1 201 17 minecraft:copper_ore
execute if score #zs room matches 2 run fill -13 207 0 -12 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill -14 203 0 -13 204 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 0 -20 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -6 206 19 -1 209 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 204 19 -3 206 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -16 205 19 -15 205 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -10 201 1 -3 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 2 -11 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 4 -7 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 1 -15 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 1 -15 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 2 -17 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 2 -17 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 1 -17 202 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 203 1 -17 203 1 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 1 -11 207 1 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 208 1 -11 208 1 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 1 -13 207 1 minecraft:stone
execute if score #zs room matches 2 run fill -14 208 1 -13 208 1 minecraft:tuff
execute if score #zs room matches 2 positioned -14 201 18 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -9 202 5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -19 201 16 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned -10 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -6 201 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -9 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -2 203 1 minecraft:wall_torch[facing=west]
return 3
