# @s = 홍련의 몸: #sX #sY #sZ #sW cb = 이번 세계 틱 앞의 자리 − 지금 자리(칸 · 도 × 100). 앞 자리 #px #py #pz #pw 는 리그의 follow 가 적는다
scoreboard players operation #sX cb = #px hrRigQ
scoreboard players operation #sX cb -= @s hrRigQx
scoreboard players operation #sY cb = #py hrRigQ
scoreboard players operation #sY cb -= @s hrRigQy
scoreboard players operation #sZ cb = #pz hrRigQ
scoreboard players operation #sZ cb -= @s hrRigQz
scoreboard players operation #sW cb = #pw hrRigQ
scoreboard players operation #sW cb -= @s hrRigQw
execute if score #sW cb matches 18001.. run scoreboard players remove #sW cb 36000
execute if score #sW cb matches ..-18001 run scoreboard players add #sW cb 36000
