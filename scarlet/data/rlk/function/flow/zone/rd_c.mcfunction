# (매크로 bx by bz: 공터 중심이 든 블록) 그 청크가 읽혀 있지 않으면 #ok fl 0
$execute in minecraft:overworld unless loaded $(bx) $(by) $(bz) run scoreboard players set #ok fl 0
