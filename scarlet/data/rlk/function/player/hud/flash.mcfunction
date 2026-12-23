# 발동 섬광이 바뀜(#fl sk: player/hud/flash_n): 베타 = 흰 원판, 버스트 = 붉은 원판과 불의 테 위에 흰 그림
scoreboard players operation #hFl sk = #fl sk
scoreboard players set #hS sk 1
data modify storage rlk:hud v.extra[17] set value {text:"",color:"#FDFF00"}
execute if score #fl sk matches 0 run return 0
scoreboard players operation #n sk = #fl sk
scoreboard players operation #n sk %= #10 tmp
execute store result storage rlk:hud a.k int 1 run scoreboard players get #n sk
scoreboard players operation #fl sk /= #10 tmp
scoreboard players operation #fl sk %= #10 tmp
scoreboard players remove #fl sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #fl sk
execute if score #hFl sk matches ..99 run function rlk:player/hud/flash_set with storage rlk:hud a
execute if score #hFl sk matches 100.. run function rlk:player/hud/flash_bu with storage rlk:hud a
