# 부른 쪽이 보는 방향으로 #v (1/100칸, 49까지) 걷는다(@s = 몸, 몸의 방향은 그대로). 막혔거나 경기장의 끝이면 서 있는다
execute if score #v rdm matches 10..19 positioned ^ ^ ^0.1 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score #v rdm matches 20..29 positioned ^ ^ ^0.2 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score #v rdm matches 30..39 positioned ^ ^ ^0.3 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score #v rdm matches 40..49 positioned ^ ^ ^0.4 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
scoreboard players operation #t rdm = #v rdm
scoreboard players operation #t rdm %= #c10 rdm
execute if score #t rdm matches 1 positioned as @s positioned ^ ^ ^0.01 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 2 positioned as @s positioned ^ ^ ^0.02 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 3 positioned as @s positioned ^ ^ ^0.03 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 4 positioned as @s positioned ^ ^ ^0.04 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 5 positioned as @s positioned ^ ^ ^0.05 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 6 positioned as @s positioned ^ ^ ^0.06 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 7 positioned as @s positioned ^ ^ ^0.07 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 8 positioned as @s positioned ^ ^ ^0.08 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #t rdm matches 9 positioned as @s positioned ^ ^ ^0.09 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
