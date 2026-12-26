# 이 공터의 첫 줄을 말할 때인가 (@s = 플레이어; flow/ls/tick) → 1: 공터가 가까워졌다. 싸우면서 하는 말(공터 3)은 적이 9칸 안으로 다가와 머리 위가 읽힐 때, 늦어도 싸움이 시작되고 2초 뒤(#lsC)
execute if score #flZs fl matches 0 run return run function rlk:flow/ls/near with storage rlk:flow zc
scoreboard players add #lsC fl 1
execute if score #lsC fl matches 40.. run return 1
execute at @e[tag=rlk_body,limit=1] if entity @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm,distance=..9,limit=1] run return 1
return fail
