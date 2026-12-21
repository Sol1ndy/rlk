# 구역 건설 (levelup8_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -34 200 -11 -32 200 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill -39 200 -12 -38 200 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 201 -8 -40 201 -7 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 206 -7 -40 206 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -40 205 -5 -40 207 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -40 205 -6 -40 208 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -21 205 -8 -21 208 -5 minecraft:iron_ore
execute if score #zs room matches 2 run fill -21 201 -9 -21 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -21 208 -10 -21 208 -6 minecraft:iron_ore
execute if score #zs room matches 2 run fill -21 201 -20 -21 203 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -26 208 -20 -22 208 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -23 208 -20 -21 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 -20 -35 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -30 203 -20 -29 206 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -35 210 -20 -31 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -36 208 -20 -31 208 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -27 207 -1 -24 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 202 -1 -25 203 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -34 206 -1 -31 209 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -28 209 -1 -28 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -35 209 -1 -32 209 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -19 -28 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -18 -39 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 -18 -27 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 -15 -29 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -14 -37 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -13 -36 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -19 -36 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -19 -36 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -19 -29 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -30 202 -19 -29 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -18 -37 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -18 -37 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 -18 -29 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -29 202 -18 -29 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -16 -30 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -33 202 -16 -30 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -19 -31 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -35 203 -19 -31 203 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -18 -36 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 203 -18 -36 203 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -18 -30 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -30 203 -18 -30 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 -17 -31 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -33 203 -17 -31 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -17 -34 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -35 208 -17 -34 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned -35 202 -12 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -25 201 -17 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned -31 203 -16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -39 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -34 202 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -28 202 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -22 203 -9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -33 203 -2 minecraft:wall_torch[facing=north]
return 3
