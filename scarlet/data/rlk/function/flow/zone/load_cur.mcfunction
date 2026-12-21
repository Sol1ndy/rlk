# 지금 단계(#flSt 1 ~ 4)의 공터 지점을 rlk:flow zc 로
execute if score #flSt fl matches 1 run function rlk:flow/zone/load {n:1}
execute if score #flSt fl matches 2 run function rlk:flow/zone/load {n:2}
execute if score #flSt fl matches 3 run function rlk:flow/zone/load {n:3}
execute if score #flSt fl matches 4 run function rlk:flow/zone/load {n:4}
