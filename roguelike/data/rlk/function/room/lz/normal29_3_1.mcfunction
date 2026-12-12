# 구역 건설 (normal29_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 -32 -29 200 -31 minecraft:gravel
execute if score #zs room matches 2 run fill -36 200 -25 -34 200 -24 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 204 -31 -40 205 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -40 203 -29 -40 203 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 201 -40 -40 201 -37 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 201 -39 -21 203 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 -31 -21 204 -30 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -24 -21 205 -23 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 210 -29 -21 210 -28 minecraft:andesite
execute if score #zs room matches 2 run fill -33 203 -40 -29 204 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -26 206 -40 -21 208 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -33 206 -40 -28 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 -40 -38 208 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -23 209 -21 -21 210 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -37 207 -21 -36 210 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -26 201 -21 -24 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:stone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:tuff
execute if score #zs room matches 2 positioned -23 201 -35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -24 201 -26 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -24 201 -37 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -22 201 -27 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -37 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -37 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -27 203 -39 minecraft:wall_torch[facing=south]
return 3
