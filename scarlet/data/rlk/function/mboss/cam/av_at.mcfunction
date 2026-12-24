# FN-cam: 아바타를 {x,y,z}(rlk:mboss camret) 자리에 다시 만든다 (@s = 플레이어; mboss/cam/av). 좌표 쓰는 법은 mboss/cam/ret 과 같다.
$execute in minecraft:overworld positioned 0.0 0.02 0.0 positioned ~$(x) ~$(y) ~$(z) run function rlk:view/spawn
