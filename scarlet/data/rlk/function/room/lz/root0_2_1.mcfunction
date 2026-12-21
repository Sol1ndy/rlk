# 구역 건설 (root0_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 -13 -28 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill -31 200 -13 -29 200 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 -19 -40 203 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 -17 -40 209 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 -9 -40 202 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -21 203 -18 -21 205 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -21 206 -6 -21 207 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -21 207 -11 -21 207 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -20 -21 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -28 201 -20 -28 204 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -38 204 -1 -34 207 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 202 -1 -37 205 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -34 207 -1 -32 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 -1 -26 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -32 202 -1 -30 205 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -19 -34 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -18 -34 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -17 -33 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -14 -35 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -6 -35 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -5 -33 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -4 -35 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -3 -37 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -19 -37 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 -19 -37 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -18 -36 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -18 -36 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 -14 -38 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 -13 -39 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -6 -38 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 -6 -38 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -5 -36 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -5 -36 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 -19 -25 206 -19 minecraft:deepslate
execute if score #zs room matches 2 run fill -27 207 -19 -25 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -19 -28 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -28 207 -19 -28 207 -19 minecraft:tuff
execute if score #zs room matches 2 positioned -31 201 -2 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -34 202 -15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -36 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -38 203 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -26 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -22 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -29 203 -2 minecraft:wall_torch[facing=north]
return 3
