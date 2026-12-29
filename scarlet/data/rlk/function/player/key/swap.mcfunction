# 맞바꾸기가 왔다 (@s = 플레이어; player/key/run): 새로 누른 F 인가, 누르고 있어 운영체제가 되풀이한 것인가. 되풀이는 처음에 5 ~ 20틱 뒤, 그 뒤로는 한두 틱마다 온다
scoreboard players set #kRp view 0
# F 에 이동 입력도 걸려 있으면: F 가 눌려 있던 동안에 온 것은 되풀이다. 이 줄에서 #kF 는 아직 앞 틱의 값이다
execute if score #kyL opt matches 1..2 if score #kF view matches 1 run scoreboard players set #kRp view 1
# 다만 떼었다 곧바로 다시 누르면 떼어 있던 순간이 서버의 두 틱 사이에 묻혀 눌린 채로 보이기도 한다. 누른 지 3 ~ 4틱의 것은 새로 누른 것이다(되풀이는 그렇게 일찍 시작하지 않는다)
execute if score #kRp view matches 1 if score #kFe view matches 0 if score #kRn view matches 0 if score #kFt view matches 3..4 run scoreboard players set #kRp view 0
# 1 ~ 2틱의 것(빠르게 두 번 누른 F)도 새로 누른 것이다. 다만 떼는 것이 보일 때까지 한 번뿐이고(again), 되풀이가 일찍 시작되는 컴퓨터(#dkD 가 7 까지)에서는 되풀이와 가릴 수 없어 되풀이로 본다
execute if score #dkD cb matches 8.. if score #kRp view matches 1 if score #kFe view matches 0 if score #kRn view matches 0 if score #kFt view matches ..2 run function rlk:player/key/again
# 5 ~ 8틱의 것도 되풀이가 시작될 때(#dkD cb: 이 컴퓨터의 처음 되풀이까지의 틱, player/def/key_ev)보다 세 틱 이상 이르면 새로 누른 것이다(again). 떼는 것이 보일 때까지 한 번뿐이다(#kFe 1). 그 뒤의 틱은 세지 않으므로(player/key/run) 언제의 것인지 모른다
scoreboard players operation #kT view = #dkD cb
scoreboard players remove #kT view 3
execute if score #kRp view matches 1 if score #kFe view matches 0 if score #kRn view matches 0 if score #kFt view matches 5..8 if score #kFt view <= #kT view run function rlk:player/key/again
# 그렇게 본 것 뒤로 떼지 않은 채 둘이 더 오면 그것이 처음 되풀이였다: 이 컴퓨터의 틱을 배운다. 막기가 하나 더 나가는 것은 그 처음 한 번뿐이다
execute if score #kRp view matches 1 if score #kFe view matches 1 if score #kRn view matches 1 if score #kFl view matches 5.. run scoreboard players operation #dkD cb = #kFl view
execute if score #dkD cb matches ..6 run scoreboard players set #dkD cb 5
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
