# 표식이 보는 쪽 10.5칸 앞, 설 수 없으면 두 쪽으로 15도씩 넓혀 가며 화면의 ±94도 안에서 설 수 있는 첫 자리
execute positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
# 화면 안에서 경기장의 가운데에 가장 가까워지는 쪽에도 설 수 없으면 이 거리에는 자리가 없다
execute if score #bkC rdm matches -94..94 facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^10.5 unless function rlk:mboss/mv/ok run return fail
execute if score #bkC rdm matches 95.. rotated as @a[tag=player,limit=1] rotated ~94 0 positioned ^ ^ ^10.5 unless function rlk:mboss/mv/ok run return fail
execute if score #bkC rdm matches ..-95 rotated as @a[tag=player,limit=1] rotated ~-94 0 positioned ^ ^ ^10.5 unless function rlk:mboss/mv/ok run return fail
execute if score #bkA rdm matches ..79 rotated ~15 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -79.. rotated ~-15 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..64 rotated ~30 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -64.. rotated ~-30 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..49 rotated ~45 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -49.. rotated ~-45 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..34 rotated ~60 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -34.. rotated ~-60 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..19 rotated ~75 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -19.. rotated ~-75 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..4 rotated ~90 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches -4.. rotated ~-90 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-11 rotated ~105 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 11.. rotated ~-105 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-26 rotated ~120 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 26.. rotated ~-120 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-41 rotated ~135 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 41.. rotated ~-135 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-56 rotated ~150 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 56.. rotated ~-150 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-71 rotated ~165 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 71.. rotated ~-165 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches ..-86 rotated ~180 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute if score #bkA rdm matches 86.. rotated ~-180 0 positioned ^ ^ ^10.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
return fail
