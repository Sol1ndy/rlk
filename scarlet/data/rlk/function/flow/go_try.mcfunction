# (매크로 x y z yaw pitch; @s = 플레이어) 목적지 청크가 읽혔으면(또는 100틱이 지났으면) 옮긴다. 고정한 청크는 flow/fc_tick 이 60틱 뒤에 푼다
$execute if score #flGoT fl matches ..100 in minecraft:overworld positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return 0
scoreboard players set #flGo fl 0
function rlk:flow/tp with storage rlk:flow go
