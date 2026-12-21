# (매크로 cx cy cz bx by bz ro n) 싸우는 공터의 몹이 모두 쓰러졌는지. 몸이 공터 가까이(ro) 있고 그 중심 청크가 읽혀 있을 때만 센다(읽히지 않은
# 청크의 몹은 셀 수 없으므로 없는 것으로 보지 않게). 두 번 잇달아(0.5초 간격) 하나도 없으면 공터를 깸(flow/zone/clear)
$execute in minecraft:overworld unless loaded $(bx) $(by) $(bz) run return 0
$execute in minecraft:overworld positioned $(cx) $(cy) $(cz) unless entity @e[tag=rlk_body,distance=..$(ro),limit=1] run return 0
$execute if entity @e[tag=rlk_fl_placeholder,tag=rlk_fl_z$(n),limit=1] run return run scoreboard players set #flN fl 0
scoreboard players add #flN fl 1
execute if score #flN fl matches 2.. run function rlk:flow/zone/clear
