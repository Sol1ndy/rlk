# 날아가는 길의 한 틱(@s = 몸; core/kd/tick 과 bal_tick 이 #kdm 이 1 이상인 동안). 맞은 틱이 #kdm 1 이고, 다음 틱에 와 있을 자리 = 맞은 자리 + 길 x 천분율.
# 자리는 언제나 맞은 자리에서 새로 셈한다: 멈춘 틱(퍼펙트 패링의 멈춤, 일시 정지)이 끼어도 길은 같다. 한 틱짜리 mv/glide 이므로 틀의 규칙(아바타와의
# 거리, 다음 자리의 짐작)이 그대로 맞는다. 처음 네 틱에는 아바타 쪽으로 돈다: 등을 보이고 맞아도 뒤로 날아가 등으로 떨어진다.
execute if score #kdm hr matches ..4 run function rlk:mboss/mv/turn {max:45}
scoreboard players set #t hr 1000
execute if score #kdm hr matches 1 run scoreboard players set #t hr 66
execute if score #kdm hr matches 2 run scoreboard players set #t hr 132
execute if score #kdm hr matches 3 run scoreboard players set #t hr 198
execute if score #kdm hr matches 4 run scoreboard players set #t hr 264
execute if score #kdm hr matches 5 run scoreboard players set #t hr 330
execute if score #kdm hr matches 6 run scoreboard players set #t hr 396
execute if score #kdm hr matches 7 run scoreboard players set #t hr 462
execute if score #kdm hr matches 8 run scoreboard players set #t hr 528
execute if score #kdm hr matches 9 run scoreboard players set #t hr 594
execute if score #kdm hr matches 10 run scoreboard players set #t hr 660
execute if score #kdm hr matches 11 run scoreboard players set #t hr 697
execute if score #kdm hr matches 12 run scoreboard players set #t hr 733
execute if score #kdm hr matches 13 run scoreboard players set #t hr 770
execute if score #kdm hr matches 14 run scoreboard players set #t hr 806
execute if score #kdm hr matches 15 run scoreboard players set #t hr 843
execute if score #kdm hr matches 16 run scoreboard players set #t hr 876
execute if score #kdm hr matches 17 run scoreboard players set #t hr 905
execute if score #kdm hr matches 18 run scoreboard players set #t hr 930
execute if score #kdm hr matches 19 run scoreboard players set #t hr 952
execute if score #kdm hr matches 20 run scoreboard players set #t hr 969
execute if score #kdm hr matches 21 run scoreboard players set #t hr 983
execute if score #kdm hr matches 22 run scoreboard players set #t hr 992
execute if score #kdm hr matches 23 run scoreboard players set #t hr 998
scoreboard players operation #t2 hr = #kdx1 hr
scoreboard players operation #t2 hr -= #kdx0 hr
scoreboard players operation #t2 hr *= #t hr
scoreboard players operation #t2 hr /= #c1000 hr
scoreboard players operation #t2 hr += #kdx0 hr
scoreboard players operation #t3 hr = #kdz1 hr
scoreboard players operation #t3 hr -= #kdz0 hr
scoreboard players operation #t3 hr *= #t hr
scoreboard players operation #t3 hr /= #c1000 hr
scoreboard players operation #t3 hr += #kdz0 hr
# 높이: 바닥. 공중에서 맞았으면 거기까지 떨어진다. 서서 맞았을 때 뜨는 높이는 클립 안에 있다
scoreboard players set #t4 hr 0
execute if score #kdm hr matches ..9 run function rlk:boss/scarlet/core/kd/path_y
scoreboard players add #t4 hr 201000
execute at @s run function rlk:mboss/mv/glide {t:1}
scoreboard players operation @s mbMvX1 = #t2 hr
scoreboard players operation @s mbMvY1 = #t4 hr
scoreboard players operation @s mbMvZ1 = #t3 hr
execute if score #kdm hr matches 12 run function rlk:boss/scarlet/core/kd/land
execute if score #kdm hr matches 13..21 if score #kds hr matches 4.. run function rlk:boss/scarlet/core/kd/skid
execute if score #kdm hr matches 16 at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:9}
execute if score #kdm hr matches 16 at @s run function rlk:boss/scarlet/fx/snd/land_grass
scoreboard players add #kdm hr 1
execute if score #kdm hr matches 25.. run scoreboard players set #kdm hr 0
