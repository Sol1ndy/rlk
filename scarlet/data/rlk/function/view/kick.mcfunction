# 아바타가 바닐라 타격에 밀린 것을 #kk view % 만 남긴다 (@s = 플레이어; view/av_tick, 판정 뒤). 때린 틱의 물리가 옮긴 첫 걸음은 아직 화면에
# 나가지 않았으므로, 마지막으로 보낸 자리(rlk:pos body)에서 다시 센다. 공중에 떠 있던 몸은 그대로 둔다(0 % 는 공중에서도 멈춘다)
execute unless score #kk view matches 0 if score @s pmAirN matches 3.. run return 0
function rlk:view/lead_pos
execute store result score #lx view run data get storage rlk:pos p[0] 10000
execute store result score #lq view run data get storage rlk:pos body[0] 10000
scoreboard players operation #lx view -= #lq view
execute store result score #lz view run data get storage rlk:pos p[2] 10000
execute store result score #lq view run data get storage rlk:pos body[2] 10000
scoreboard players operation #lz view -= #lq view
execute unless score #lx view matches -10000..10000 run return 0
execute unless score #lz view matches -10000..10000 run return 0
execute if score #kk view matches 0 run return run function rlk:view/kick0
scoreboard players operation #lx view *= #kk view
scoreboard players operation #lx view /= #100 tmp
scoreboard players operation #lz view *= #kk view
scoreboard players operation #lz view /= #100 tmp
data modify storage rlk:pos q set from storage rlk:pos body
execute store result score #lq view run data get storage rlk:pos body[0] 10000
scoreboard players operation #lq view += #lx view
execute store result storage rlk:pos q[0] double 0.0001 run scoreboard players get #lq view
execute store result score #lq view run data get storage rlk:pos body[2] 10000
scoreboard players operation #lq view += #lz view
execute store result storage rlk:pos q[2] double 0.0001 run scoreboard players get #lq view
function rlk:view/lead_put
execute store result score #lx view run data get entity @e[tag=rlk_av,limit=1] Motion[0] 10000
execute store result score #lz view run data get entity @e[tag=rlk_av,limit=1] Motion[2] 10000
scoreboard players operation #lx view *= #kk view
scoreboard players operation #lx view /= #100 tmp
scoreboard players operation #lz view *= #kk view
scoreboard players operation #lz view /= #100 tmp
data modify entity @e[tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
execute store result entity @e[tag=rlk_av,limit=1] Motion[0] double 0.0001 run scoreboard players get #lx view
execute store result entity @e[tag=rlk_av,limit=1] Motion[2] double 0.0001 run scoreboard players get #lz view
