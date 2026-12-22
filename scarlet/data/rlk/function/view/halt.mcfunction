# 걷다가 모든 이동 키를 뗀 틱, 땅 위 (@s = 플레이어; view/idle). 앞 틱의 물리가 옮긴 걸음은 아직 화면에 나가지 않았다: 그 걸음의 35 % 만 보이고, 남은
# 속도도 앞 속도의 15 % 로 줄인다(합쳐 0.12칸쯤 더 미끄러지고 선다; 바닐라의 마찰로만 서면 0.5칸)
function rlk:view/lead_pos
execute store result score #lx view run data get storage rlk:pos p[0] 10000
execute store result score #lq view run data get storage rlk:pos body[0] 10000
scoreboard players operation #lx view -= #lq view
execute store result score #lz view run data get storage rlk:pos p[2] 10000
execute store result score #lq view run data get storage rlk:pos body[2] 10000
scoreboard players operation #lz view -= #lq view
scoreboard players set #lq view 35
scoreboard players operation #lx view *= #lq view
scoreboard players operation #lx view /= #100 tmp
scoreboard players operation #lz view *= #lq view
scoreboard players operation #lz view /= #100 tmp
function rlk:view/lead
scoreboard players set #lq view 15
scoreboard players operation #vOX view *= #lq view
scoreboard players operation #vOX view /= #100 tmp
scoreboard players operation #vOZ view *= #lq view
scoreboard players operation #vOZ view /= #100 tmp
execute store result entity @e[tag=rlk_av,limit=1] Motion[0] double 0.0001 run scoreboard players get #vOX view
execute store result entity @e[tag=rlk_av,limit=1] Motion[2] double 0.0001 run scoreboard players get #vOZ view
