# 날아가는 길의 한 틱(@s = 몸): 다음 틱에 와 있을 자리 = 처음 자리 + 길 x 천분율. 멈춘 틱이 끼어도 길은 같다
execute if score #kdm rdm matches ..4 run function rlk:mboss/mv/turn {max:45}
scoreboard players set #t rdm 1000
execute if score #kdm rdm matches 1 run scoreboard players set #t rdm 66
execute if score #kdm rdm matches 2 run scoreboard players set #t rdm 132
execute if score #kdm rdm matches 3 run scoreboard players set #t rdm 198
execute if score #kdm rdm matches 4 run scoreboard players set #t rdm 264
execute if score #kdm rdm matches 5 run scoreboard players set #t rdm 330
execute if score #kdm rdm matches 6 run scoreboard players set #t rdm 396
execute if score #kdm rdm matches 7 run scoreboard players set #t rdm 462
execute if score #kdm rdm matches 8 run scoreboard players set #t rdm 528
execute if score #kdm rdm matches 9 run scoreboard players set #t rdm 594
execute if score #kdm rdm matches 10 run scoreboard players set #t rdm 660
execute if score #kdm rdm matches 11 run scoreboard players set #t rdm 697
execute if score #kdm rdm matches 12 run scoreboard players set #t rdm 733
execute if score #kdm rdm matches 13 run scoreboard players set #t rdm 770
execute if score #kdm rdm matches 14 run scoreboard players set #t rdm 806
execute if score #kdm rdm matches 15 run scoreboard players set #t rdm 843
execute if score #kdm rdm matches 16 run scoreboard players set #t rdm 876
execute if score #kdm rdm matches 17 run scoreboard players set #t rdm 905
execute if score #kdm rdm matches 18 run scoreboard players set #t rdm 930
execute if score #kdm rdm matches 19 run scoreboard players set #t rdm 952
execute if score #kdm rdm matches 20 run scoreboard players set #t rdm 969
execute if score #kdm rdm matches 21 run scoreboard players set #t rdm 983
execute if score #kdm rdm matches 22 run scoreboard players set #t rdm 992
execute if score #kdm rdm matches 23 run scoreboard players set #t rdm 998
scoreboard players operation #t2 rdm = #kdx1 rdm
scoreboard players operation #t2 rdm -= #kdx0 rdm
scoreboard players operation #t2 rdm *= #t rdm
scoreboard players operation #t2 rdm /= #c1000 rdm
scoreboard players operation #t2 rdm += #kdx0 rdm
scoreboard players operation #t3 rdm = #kdz1 rdm
scoreboard players operation #t3 rdm -= #kdz0 rdm
scoreboard players operation #t3 rdm *= #t rdm
scoreboard players operation #t3 rdm /= #c1000 rdm
scoreboard players operation #t3 rdm += #kdz0 rdm
execute at @s run function rlk:mboss/mv/glide {t:1}
scoreboard players operation @s mbMvX1 = #t2 rdm
scoreboard players operation @s mbMvZ1 = #t3 rdm
execute if score #kdm rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:13}
execute if score #kdm rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^0 ^0.2 ^-0.4 run function rlk:boss/raiden/fx/snd/thud
execute if score #kdm rdm matches 15 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
execute if score #kdm rdm matches 18 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
scoreboard players add #kdm rdm 1
execute if score #kdm rdm matches 25.. run scoreboard players set #kdm rdm 0
