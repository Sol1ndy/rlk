# (매크로 x y z yaw) 세계 스폰 = 맵의 스폰(새 플레이어 · 부활 자리가 없는 플레이어가 골짜기에서 시작)
$execute in minecraft:overworld positioned $(x) $(y) $(z) run setworldspawn ~ ~ ~ $(yaw) 0
