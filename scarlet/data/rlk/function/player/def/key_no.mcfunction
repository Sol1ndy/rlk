# 재사용 대기 중에 누른 닷지 키 (@s = 플레이어, at @s; player/def/key_wait): 기다린 두 틱을 되돌려 누른 때의 대기(dashCool)와 앞의 시도에서 지난 틱(#dgTry cb)으로 본다. 그러지 않으면 거절될 것(player/dash_fail)이 선입력이 된다
scoreboard players add @s dashCool 2
scoreboard players add #dgTry cb 2
function rlk:player/def/key_dodge
scoreboard players remove @s dashCool 2
scoreboard players remove #dgTry cb 2
