# 구역 건설 (normal16_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 2 200 36 6 200 38 minecraft:deepslate
execute if score #zs room matches 2 run fill 13 200 29 16 200 30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 207 30 0 209 31 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 31 0 208 35 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 206 34 0 207 37 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 22 19 202 26 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 23 19 203 28 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 29 19 210 32 minecraft:iron_ore
execute if score #zs room matches 2 run fill 6 201 20 9 203 20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 203 20 12 206 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 14 201 20 15 204 20 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 203 20 6 203 20 minecraft:andesite
execute if score #zs room matches 2 run fill 14 207 20 15 209 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 202 20 14 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 210 39 17 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 208 39 12 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 204 39 9 205 39 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 12 210 39 16 210 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 24 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 24 2 201 24 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 25 1 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 35 13 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 36 9 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 36 17 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 37 10 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 37 17 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 21 2 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 21 2 202 23 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 36 13 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 10 202 36 13 202 36 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 37 15 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 11 202 37 15 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill 0 186 30 4 199 39 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 186 31 3 186 38 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 187 31 3 188 38 minecraft:lava
execute if score #zs room matches 3 run fill 1 189 31 3 201 38 minecraft:air
execute if score #zs room matches 3 positioned 3 201 27 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned 17 201 21 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 10 202 38 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned 4 201 31 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 3 positioned 11 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 13 201 25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 10 201 27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 13 205 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 1 203 28 minecraft:wall_torch[facing=east]
return 4
