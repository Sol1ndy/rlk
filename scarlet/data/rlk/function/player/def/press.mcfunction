# @s = 플레이어, at @s. 받은 F(패링 입력): 지금 틱을 찍고 다음 입력까지 #parGap 틱. 진행 중인 평타는 끊고(닷지와 같게) 가드 자세. 막으면 player/def/par_use 가 기다림을
# #parChain 틱으로 줄인다(어느 단계든)
# 연타: 잇달아 헛누른 F 의 수 #parN 0 ~ 3. 앞의 F 가 아무것도 막지 못했는데 #parNear 틱 안에 또 누르면 하나 늘고, 그보다 쉬었다 누르면 0 이 된다. 막으면 하나 준다(par_use):
# 다만 수를 늘린 F(#parB 1)가 막은 것으로는 줄지 않는다. 헛누름과 막음이 번갈아 나오는 것은 박자를 듣지 않고 두드리는 것이다
# 이 F 의 퍼펙트의 창은 #parN 이 2 면 2틱 좁고, 3 이면 없다(#parC, player/def/judge2: 2단계도 없이 1단계로만 막는다). 하나까지는 잃는 것이 없다: 한 번 잘못 누른 손은 다음 타를 그대로 받아낸다.
# 늦게 누른 F(그대로 맞은 지 #parLate 틱 안)는 세지 않고 기다림도 #parChain 틱이다: 놓친 타에 뒤늦게 누른 것이 다음 타를 막지 못하게 하지 않는다
scoreboard players operation #t cb = #now cb
scoreboard players operation #t cb -= @s parAt
scoreboard players operation #parL cb = #now cb
scoreboard players operation #parL cb -= #htAt cb
execute if score #t cb >= #parNear tmp run scoreboard players set #parN cb 0
scoreboard players set #parB cb 0
execute if score #t cb < #parNear tmp if score #parL cb > #parLate tmp if score @s parHit < @s parAt run scoreboard players set #parB cb 1
execute if score #parB cb matches 1 if score #parN cb matches ..2 run scoreboard players add #parN cb 1
scoreboard players set #parC cb 0
execute if score #parN cb matches 2 run scoreboard players set #parC cb 2
execute if score #parN cb matches 3.. run scoreboard players set #parC cb 99
scoreboard players operation @s parAt = #now cb
scoreboard players operation @s parLk = #now cb
execute if score #parL cb > #parLate tmp run scoreboard players operation @s parLk += #parGap tmp
execute if score #parL cb <= #parLate tmp run scoreboard players operation @s parLk += #parChain tmp
function rlk:player/def/beat/act
scoreboard players set @s comboStep 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s atkCD 0
# 막는 동안은 느리게 걷는다(player/def/slow)
scoreboard players set #gdA view 1
function rlk:player/def/guard
