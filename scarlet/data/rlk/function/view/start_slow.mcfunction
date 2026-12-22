# 서 있다가 걷기 시작 (@s = 플레이어; view/move): 몸이 가는 쪽을 볼 때까지 속도를 줄인다. 앞으로는 바로 제 속도, 옆(90도)은 86 %, 뒤(180도)는 32 % 에서 네 틱 만에
# 제 속도. 몸이 도는 만큼 붙으므로 뒤로 미끄러지는 것처럼 보이지 않는다
scoreboard players operation #lt view = #tr view
execute if score #lt view matches ..-1 run scoreboard players operation #lt view *= #neg1 tmp
execute if score #lt view matches ..3999 run return run scoreboard players set #vGo view 0
scoreboard players set #tnK view 2
# 벽에 막혀 있던 틱 수를 버린다: 첫 틱부터 걷는 다리로(char/motion/observe_run 이 4틱부터 선 자세로 친다)
scoreboard players set @s pmStall 0
# 속도 % = 140 − 0.6 × 남은 각도, 30 ~ 100
scoreboard players set #lq view 6
scoreboard players operation #lt view *= #lq view
scoreboard players operation #lt view /= #1000 tmp
scoreboard players set #lq view 140
scoreboard players operation #lq view -= #lt view
execute if score #lq view matches ..29 run scoreboard players set #lq view 30
execute if score #lq view matches 101.. run scoreboard players set #lq view 100
scoreboard players operation #sp view *= #lq view
scoreboard players operation #sp view /= #100 tmp
