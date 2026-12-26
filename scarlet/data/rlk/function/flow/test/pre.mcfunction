# 시험 앞정리 (실행자 없음): 진행 중인 홍련전을 접고(보상 · 훅 없음), 공터의 자리 표시 몹 · 기다리는 글 · 기다리는 클리어(#flCl)를 지운다
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
function rlk:flow/op/cut
scoreboard players add #flGen fl 1
kill @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm]
data remove storage rlk:flow pk
scoreboard players set #flCl fl 0
scoreboard players set #flZs fl 0
