# 구역 건설 (normal22_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 -4 -29 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 210 -12 -40 210 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -40 203 -9 -40 205 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 -18 -40 210 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -11 -40 202 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -40 208 -20 -40 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -15 -21 205 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 206 -4 -21 208 -3 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 202 -7 -21 203 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill -31 204 -20 -28 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -38 208 -20 -37 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -40 203 -20 -39 203 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -28 207 -20 -24 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -30 208 -20 -25 208 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -38 208 -1 -38 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -23 201 -1 -21 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -28 210 -1 -26 210 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -34 210 -1 -31 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -35 201 -17 -35 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -16 -36 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 -16 -32 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -15 -37 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 -15 -31 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -10 -38 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -9 -37 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -8 -36 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -14 -36 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -14 -36 202 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 -13 -38 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -9 -36 202 -9 minecraft:tuff
execute if score #zs room matches 2 positioned -37 201 -17 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -39 201 -7 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -37 203 -12 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -26 201 -2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -39 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -25 201 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -34 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -39 203 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -39 204 -14 minecraft:wall_torch[facing=east]
return 3
