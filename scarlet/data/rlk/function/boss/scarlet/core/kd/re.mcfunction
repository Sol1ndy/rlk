# /reload 이 넉다운 도중에 몸을 서 있는 자세로 다시 만들었다(@s = 몸): 멈춘 틱의 자세로 되돌린다(다음 rig/tick 이 hrRigT 다음 틱을 보인다).
execute if score #kd hr matches 69.. run function rlk:boss/scarlet/rig/play/grog_in
execute if score #kd hr matches 21..68 run function rlk:boss/scarlet/rig/play/down
execute if score #kd hr matches ..20 run function rlk:boss/scarlet/rig/play/kipup
scoreboard players set #t hr 80
execute if score #kd hr matches 21..68 run scoreboard players set #t hr 88
execute if score #kd hr matches ..20 run scoreboard players set #t hr 20
scoreboard players operation #t hr -= #kd hr
execute if score #t hr matches 40.. run scoreboard players remove #t hr 40
scoreboard players operation @s hrRigT = #t hr
