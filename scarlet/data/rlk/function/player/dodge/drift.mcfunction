# @s = 플레이어, at 몸 rotated ~ 0 (player/tick, #dgDr cb 1 이상). 퍼펙트 닷지의 도약(player/dodge/speed5) 뒤, 공중에 뜬 동안의 밀림:
# 느린 화면 속에서 한 틱 0.044칸(실제 틱 3~9), 세계가 풀리는 10~12틱에 0.152 + 0.112 + 0.088칸(모두 0.66칸; 값은 넷으로 나누어떨어지게: 한 틱에 서브스텝 넷). 평타 · 스킬은 이 동안에도 나간다(dashMoveT 는 0):
# 다른 행동이 넘는 동작(클립 pdodge = 12)을 끊었으면 밀림도 끝. 벽 · 홍련의 몸 앞에서도 끝
execute unless score @s pmClip matches 12 run return run scoreboard players set #dgDr cb 0
scoreboard players set #dgSp tmp 44
execute if score #dgDr cb matches 3 run scoreboard players set #dgSp tmp 152
execute if score #dgDr cb matches 2 run scoreboard players set #dgSp tmp 112
execute if score #dgDr cb matches 1 run scoreboard players set #dgSp tmp 88
scoreboard players remove #dgDr cb 1
function rlk:player/dodge/step
execute if score #dstop tmp matches 2.. run scoreboard players set #dgDr cb 0
scoreboard players set @s dashMoveT 0
