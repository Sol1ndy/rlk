# (매크로 n v) 관문 n(1 ~ 4, 5 = 경기장 도착 틈)을 닫아 둠(v 1) / 열어 둠(v 0). 실제로 맞추는 것은 flow/gate/tick(바로, 청크가 없으면 고정하고)
$scoreboard players set #flG$(n) fl $(v)
$scoreboard players set #flGd$(n) fl 1
