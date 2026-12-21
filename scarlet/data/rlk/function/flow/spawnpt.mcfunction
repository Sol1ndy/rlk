# (매크로 x y z yaw; @s = 플레이어) 바닐라 부활 자리(/kill · 공허로 죽었을 때). 블록 좌표는 그 지점이 든 블록.
$execute in minecraft:overworld positioned $(x) $(y) $(z) run spawnpoint @s ~ ~ ~ $(yaw) 0
