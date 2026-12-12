# 구역 건설 (normal21_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 -10 -24 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 207 -16 -40 209 -15 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 210 -11 -40 210 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 208 -12 -21 210 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 -9 -21 210 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -21 210 -5 -21 210 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -21 206 -20 -21 208 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill -38 201 -20 -33 201 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -40 207 -20 -36 209 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -31 204 -1 -29 207 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -37 201 -1 -36 201 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -39 201 -1 -38 202 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 201 -10 -37 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -6 -37 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -4 -39 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -4 -39 208 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -40 186 -20 -31 199 -16 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 186 -19 -32 186 -17 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 187 -19 -32 188 -17 minecraft:lava
execute if score #zs room matches 3 run fill -39 189 -19 -32 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -31 201 -15 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -26 201 -19 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 3 positioned -35 201 -11 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 3 positioned -37 201 -16 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 3 positioned -27 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -33 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -38 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock -34 204 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -22 203 -7 minecraft:wall_torch[facing=west]
return 4
