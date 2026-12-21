# (매크로 v) 공터 #flSt 의 관문: 앞(관문 n, 공터 출구 쪽)과 뒤(관문 n − 1; Z1 의 뒤는 막다른 스폰 공터라 없음)를 닫아 둠(v 1) / 열어 둠(v 0)
$execute if score #flSt fl matches 1 run function rlk:flow/gate/set {n:1,v:$(v)}
$execute if score #flSt fl matches 2 run function rlk:flow/gate/set {n:1,v:$(v)}
$execute if score #flSt fl matches 2 run function rlk:flow/gate/set {n:2,v:$(v)}
$execute if score #flSt fl matches 3 run function rlk:flow/gate/set {n:2,v:$(v)}
$execute if score #flSt fl matches 3 run function rlk:flow/gate/set {n:3,v:$(v)}
$execute if score #flSt fl matches 4 run function rlk:flow/gate/set {n:3,v:$(v)}
$execute if score #flSt fl matches 4 run function rlk:flow/gate/set {n:4,v:$(v)}
