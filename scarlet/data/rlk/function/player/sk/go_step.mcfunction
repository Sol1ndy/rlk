# (매크로 v n) 몸이 보는 쪽으로 n 틱 동안 한 틱에 v(칸 × 1000)씩 나아간다. 다음 틱부터 (player/sk/step)
$scoreboard players set #spV sk $(v)
$scoreboard players set #spN sk $(n)
function rlk:player/sk/step
