# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 큰 것이 물에 떨어진다. {r} = 넓이(10분의 1칸): 8 까지는 매듭 하나, 넘으면 날이나 갑주의 조각. 떨어진 자리의 바닥에서 부른다
$scoreboard players set #rdfR tmp $(r)
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/out/splash
execute if score #rdfV tmp matches 1 rotated ~117 ~ run function rlk:boss/raiden/fx/e/out/splash
execute if score #rdfV tmp matches 2 rotated ~-126 ~ run function rlk:boss/raiden/fx/e/out/splash
