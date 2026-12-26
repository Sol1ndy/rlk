# 맞바꾸기가 왔다 (@s = 플레이어; player/key/run): 새로 누른 F 인가, 누르고 있어 운영체제가 되풀이한 것인가. 되풀이는 처음에 5 ~ 20틱 뒤, 그 뒤로는 한두 틱마다 온다
scoreboard players set #kRp view 0
# F 에 이동 입력도 걸려 있으면: F 가 눌려 있던 동안에 온 것은 되풀이다. 다만 누른 지 네 틱 안의 것은 새로 누른 것이다(되풀이는 그렇게 일찍 오지 않는다). 이 줄에서 #kF 는 아직 앞 틱의 값이다
execute if score #kyL opt matches 1..2 if score #kF view matches 1 if score #kFt view matches 5.. run scoreboard players set #kRp view 1
# 떼는 틱에 온 것은(그 입력이 막 꺼졌다) 되풀이가 이미 이어지고 있었으면 그 마지막 것이고, 아직이면 떼자마자 새로 누른 것이다
execute if score #kRp view matches 1 if score #kI view matches 0 if score #kRn view matches 0 if score #kFt view matches ..7 run scoreboard players set #kRp view 0
# 맞바꾸기만 오면: 두 틱 안에 이어 온 것은 되풀이다(사람은 그렇게 빨리 두드리지 못한다). 이미 이어지고 있으면 네 틱까지 비어도 되풀이다(한 틱에 둘이 오면 서로 되돌려 보이지 않는다)
execute unless score #kyL opt matches 1..2 if score #kWt view matches ..2 run scoreboard players set #kRp view 1
execute unless score #kyL opt matches 1..2 if score #kH view matches 1 if score #kWt view matches ..4 run scoreboard players set #kRp view 1
scoreboard players set #kWt view 0
scoreboard players operation #kWj view = #kI view
execute if score #kIp view matches 1 run scoreboard players set #kWj view 1
execute if score #kWj view matches 1 run scoreboard players set #kyM opt 0
execute if score #kRp view matches 1 run return run scoreboard players add #kRn view 1
scoreboard players set #kRn view 0
scoreboard players set #kFn view 1
scoreboard players set #kFt view 0
