# 구역 건설 (normal23_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -9 200 -56 -6 200 -55 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 200 -46 -25 200 -45 minecraft:gravel
execute if score #zs room matches 5 run fill -4 200 -40 -2 200 -37 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 200 -47 -18 200 -46 minecraft:gravel
execute if score #zs room matches 5 run fill -60 204 -54 -60 204 -49 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 205 -59 -60 206 -59 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 210 -56 -60 210 -53 minecraft:andesite
execute if score #zs room matches 5 run fill -60 206 -58 -60 208 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -52 205 -60 -47 205 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -60 -44 201 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -53 205 -60 -50 207 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -54 207 -60 -53 207 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -55 210 -41 -51 210 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -48 201 -41 -43 202 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -46 201 -41 -46 204 -41 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -54 203 -41 -52 203 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -38 202 -60 -36 202 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -33 207 -60 -31 207 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -30 206 -60 -27 209 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -33 208 -60 -30 208 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 205 -60 -34 205 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill -28 203 -60 -24 204 -60 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -25 204 -41 -23 207 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -33 208 -41 -32 210 -41 minecraft:iron_ore
execute if score #zs room matches 5 run fill -30 209 -41 -25 210 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -32 209 -41 -31 210 -41 minecraft:cobblestone
execute if score #zs room matches 6 run fill -1 206 -60 -1 207 -59 minecraft:cobblestone
execute if score #zs room matches 6 run fill -1 203 -59 -1 203 -55 minecraft:copper_ore
execute if score #zs room matches 6 run fill -1 201 -59 -1 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -11 205 -60 -6 208 -60 minecraft:iron_ore
execute if score #zs room matches 6 run fill -6 204 -60 -2 207 -60 minecraft:deepslate
execute if score #zs room matches 6 run fill -10 205 -60 -6 208 -60 minecraft:cobblestone
execute if score #zs room matches 6 run fill -20 209 -34 -20 210 -29 minecraft:cobblestone
execute if score #zs room matches 6 run fill -20 204 -31 -20 206 -27 minecraft:cobblestone
execute if score #zs room matches 6 run fill -20 204 -26 -20 204 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -1 208 -30 -1 210 -25 minecraft:cobblestone
execute if score #zs room matches 6 run fill -1 206 -25 -1 208 -23 minecraft:tuff
execute if score #zs room matches 6 run fill -1 206 -26 -1 206 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -16 208 -21 -14 209 -21 minecraft:iron_ore
execute if score #zs room matches 6 run fill -13 206 -21 -10 207 -21 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -9 204 -21 -5 204 -21 minecraft:andesite
execute if score #zs room matches 6 run fill -9 206 -21 -5 209 -21 minecraft:iron_ore
execute if score #zs room matches 6 run fill -5 201 -21 -5 201 -21 minecraft:copper_ore
execute if score #zs room matches 6 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -43 201 -59 -37 201 -59 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -59 -34 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -59 -24 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -58 -48 201 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -58 -43 201 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -58 -36 201 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -57 -51 201 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -57 -47 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -57 -44 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 -57 -35 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -56 -45 201 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -56 -35 201 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -56 -33 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -56 -25 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -46 201 -55 -46 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -55 -26 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -55 -17 201 -54 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -54 -35 201 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -54 -22 201 -52 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -54 -16 201 -52 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -53 -23 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -53 -21 201 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -53 -17 201 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -53 -15 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -52 -52 201 -52 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -52 -47 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -52 -24 201 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -52 -14 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -51 -52 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -51 -48 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -51 -25 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -51 -13 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -50 -58 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -50 -49 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -50 -45 201 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -49 -56 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -49 -44 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 -49 -36 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -55 201 -48 -55 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -48 -43 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -48 -37 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -48 -15 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -48 -12 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -47 -38 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -47 -23 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -47 -21 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -47 -9 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -46 -57 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -46 -22 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -44 -8 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -43 -59 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -42 -7 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -41 -6 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -40 -13 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -39 -17 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -36 -16 201 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -36 -8 201 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -34 -17 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -34 -14 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -33 -11 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -33 -9 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -32 -10 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -59 -32 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -33 202 -59 -32 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -59 -25 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 -59 -25 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -58 -38 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -42 202 -58 -38 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 -57 -49 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -50 202 -57 -49 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -57 -43 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -43 202 -57 -43 202 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -57 -37 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -37 202 -57 -37 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -56 -48 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 202 -56 -48 202 -52 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -56 -44 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -44 202 -56 -44 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -56 -42 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -42 202 -56 -42 202 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 -56 -38 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -38 202 -56 -38 202 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -56 -26 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -32 202 -56 -26 202 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -55 -47 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -47 202 -55 -47 202 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -55 -45 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -45 202 -55 -45 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -55 -35 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -35 202 -55 -35 202 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 -54 -36 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -36 202 -54 -36 202 -50 minecraft:tuff
execute if score #zs room matches 7 run fill -20 201 -53 -18 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -20 202 -53 -18 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -51 201 -52 -51 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -51 202 -52 -51 202 -51 minecraft:tuff
execute if score #zs room matches 7 run fill -21 201 -52 -21 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -21 202 -52 -21 202 -48 minecraft:tuff
execute if score #zs room matches 7 run fill -17 201 -52 -17 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -17 202 -52 -17 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -43 201 -51 -43 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -43 202 -51 -43 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -37 201 -51 -37 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -37 202 -51 -37 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -22 201 -51 -22 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -22 202 -51 -22 202 -47 minecraft:tuff
execute if score #zs room matches 7 run fill -16 201 -51 -16 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -16 202 -51 -16 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -42 201 -50 -42 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -42 202 -50 -42 202 -48 minecraft:tuff
execute if score #zs room matches 7 run fill -38 201 -50 -38 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -38 202 -50 -38 202 -48 minecraft:tuff
execute if score #zs room matches 7 run fill -23 201 -50 -23 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -23 202 -50 -23 202 -48 minecraft:tuff
execute if score #zs room matches 7 run fill -15 201 -50 -15 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -15 202 -50 -15 202 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -41 201 -49 -39 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -41 202 -49 -39 202 -48 minecraft:tuff
execute if score #zs room matches 7 run fill -11 201 -46 -10 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -11 202 -46 -10 202 -45 minecraft:tuff
execute if score #zs room matches 7 run fill -11 201 -44 -11 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -11 202 -44 -11 202 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -9 201 -44 -9 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -9 202 -44 -9 202 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -10 201 -41 -10 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -10 202 -41 -10 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -12 201 -40 -12 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -12 202 -40 -12 202 -34 minecraft:tuff
execute if score #zs room matches 7 run fill -16 201 -39 -13 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -16 202 -39 -13 202 -37 minecraft:tuff
execute if score #zs room matches 7 run fill -8 201 -39 -8 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -8 202 -39 -8 202 -37 minecraft:tuff
execute if score #zs room matches 7 run fill -15 201 -36 -13 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -15 202 -36 -13 202 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -13 201 -34 -13 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -13 202 -34 -13 202 -34 minecraft:tuff
execute if score #zs room matches 7 run fill -31 201 -59 -30 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -31 203 -59 -30 203 -57 minecraft:tuff
execute if score #zs room matches 7 run fill -29 201 -57 -27 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -29 203 -57 -27 203 -57 minecraft:tuff
execute if score #zs room matches 7 run fill -41 201 -56 -39 202 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -41 203 -56 -39 203 -50 minecraft:tuff
execute if score #zs room matches 7 run fill -42 201 -55 -42 202 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -42 203 -55 -42 203 -51 minecraft:tuff
execute if score #zs room matches 7 run fill -43 201 -54 -43 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -43 203 -54 -43 203 -52 minecraft:tuff
execute if score #zs room matches 7 run fill -38 201 -53 -37 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -38 203 -53 -37 203 -52 minecraft:tuff
execute if score #zs room matches 7 run fill -38 201 -51 -38 202 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -38 203 -51 -38 203 -51 minecraft:tuff
execute if score #zs room matches 7 run fill -10 201 -44 -10 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -10 203 -44 -10 203 -42 minecraft:tuff
execute if score #zs room matches 7 run fill -19 201 -24 -19 205 -22 minecraft:deepslate
execute if score #zs room matches 7 run fill -19 206 -24 -19 206 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -29 201 -59 -28 207 -58 minecraft:deepslate
execute if score #zs room matches 7 run fill -29 208 -59 -28 208 -58 minecraft:tuff
execute if score #zs room matches 7 run fill -27 201 -58 -27 207 -58 minecraft:deepslate
execute if score #zs room matches 7 run fill -27 208 -58 -27 208 -58 minecraft:tuff
execute if score #zs room matches 7 run fill -36 201 -56 -36 207 -55 minecraft:deepslate
execute if score #zs room matches 7 run fill -36 208 -56 -36 208 -55 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -48 -59 207 -45 minecraft:deepslate
execute if score #zs room matches 7 run fill -59 208 -48 -59 208 -45 minecraft:tuff
execute if score #zs room matches 7 run fill -9 201 -34 -9 207 -34 minecraft:deepslate
execute if score #zs room matches 7 run fill -9 208 -34 -9 208 -34 minecraft:tuff
execute if score #zs room matches 7 run fill -14 201 -30 -13 207 -29 minecraft:deepslate
execute if score #zs room matches 7 run fill -14 208 -30 -13 208 -29 minecraft:tuff
execute if score #zs room matches 7 run fill -27 201 -59 -27 207 -59 minecraft:stone
execute if score #zs room matches 7 run fill -27 208 -59 -27 208 -59 minecraft:tuff
execute if score #zs room matches 7 run fill -37 201 -56 -37 207 -54 minecraft:stone
execute if score #zs room matches 7 run fill -37 208 -56 -37 208 -54 minecraft:tuff
execute if score #zs room matches 7 run fill -15 201 -56 -14 207 -55 minecraft:stone
execute if score #zs room matches 7 run fill -15 208 -56 -14 208 -55 minecraft:tuff
execute if score #zs room matches 7 run fill -38 201 -55 -38 207 -54 minecraft:stone
execute if score #zs room matches 7 run fill -38 208 -55 -38 208 -54 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -49 -59 207 -49 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 -49 -59 208 -49 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -44 -59 207 -44 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 -44 -59 208 -44 minecraft:tuff
execute if score #zs room matches 7 run fill -10 201 -35 -10 207 -33 minecraft:stone
execute if score #zs room matches 7 run fill -10 208 -35 -10 208 -33 minecraft:tuff
execute if score #zs room matches 7 run fill -11 201 -34 -11 207 -34 minecraft:stone
execute if score #zs room matches 7 run fill -11 208 -34 -11 208 -34 minecraft:tuff
execute if score #zs room matches 7 run fill -13 201 -31 -12 207 -31 minecraft:stone
execute if score #zs room matches 7 run fill -13 208 -31 -12 208 -31 minecraft:tuff
execute if score #zs room matches 7 run fill -12 201 -30 -12 207 -30 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -30 -12 208 -30 minecraft:tuff
execute if score #zs room matches 7 positioned -14 201 -41 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned -42 204 -53 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -3 201 -40 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -13 201 -26 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 7 positioned -6 201 -28 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned -16 201 -32 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned -8 201 -48 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -46 202 -52 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned -24 201 -44 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned -12 201 -57 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -7 201 -56 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 7 positioned -20 201 -47 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned -43 202 -59 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 7 positioned -6 201 -42 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned -55 201 -56 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -15 202 -48 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -58 201 -53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -52 201 -49 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned -16 201 -41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -12 203 -36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -30 201 -50 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned -5 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 run setblock -52 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -2 203 -23 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -4 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -10 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock -17 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -59 203 -58 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -16 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -2 204 -59 minecraft:wall_torch[facing=west]
return 8
