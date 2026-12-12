# 구역 건설 (first4_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 12 -24 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -31 200 15 -30 200 17 minecraft:gravel
execute if score #zs room matches 2 run fill -26 200 7 -24 200 8 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 205 2 -40 206 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 4 -40 209 4 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 202 8 -40 202 11 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 16 -40 210 16 minecraft:coal_ore
execute if score #zs room matches 2 run fill -21 209 0 -21 210 2 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 202 11 -21 204 14 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 207 10 -21 209 10 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 203 12 -21 204 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 205 1 -21 208 6 minecraft:tuff
execute if score #zs room matches 2 run fill -39 210 0 -36 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -35 210 0 -31 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 0 -35 202 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -38 201 0 -37 204 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -33 210 19 -28 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -34 202 19 -34 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 202 19 -23 204 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:tuff
execute if score #zs room matches 2 positioned -31 201 4 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned -34 201 15 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -36 201 1 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 2 positioned -34 201 3 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -35 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -22 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -25 202 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -33 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -30 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -29 204 18 minecraft:wall_torch[facing=north]
return 3
