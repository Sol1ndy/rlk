# 버스트 스킬의 명령 #qb(1 ~ 4) (@s = 플레이어; player/sk/input · in/pre): 요청한다(#rq 11 ~ 14; in/try_b 가 나갈 수 있는 첫 틱에 낸다). 에너지가 모자라면 게이지만 깜빡인다
scoreboard players set #nT sk 999
function rlk:player/sk/in/cost_b
execute if score #bu sk < #cst sk run return run function rlk:player/sk/in/deny_b
scoreboard players operation #rq sk = #qb sk
scoreboard players add #rq sk 10
scoreboard players operation #rqT sk = #inBf sk
# 앞에서 기억한 닷지, 추가타 · 준비 자세는 버린다(나중에 누른 것이 나간다)
scoreboard players set @s dgBuf 0
scoreboard players set #dkW cb 0
scoreboard players set #fq sk 0
scoreboard players set #rdy sk 0
execute if score #id sk matches 0 run scoreboard players set #gr sk 0
# 누른 순간의 이동 키(기다렸다가 나가는 스킬의 방향: combat/face)
function rlk:combat/key_mem
