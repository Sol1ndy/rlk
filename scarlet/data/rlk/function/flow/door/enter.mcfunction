# 문으로 들어간다 (@s = 플레이어; flow/door/wait, SPACE): 처음이면 둘이 소용돌이로 걸어 들어가는 장면 g(지어져 있으면; 검은 화면에서 flow/op/done_g), 쓰러졌다 다시 들어갈 때는 바로 검게
function rlk:flow/door/key_off
scoreboard players set #opG fl 0
execute unless score #opE fl matches 1 run function rlk:flow/door/has {s:"g"}
execute if score #opG fl matches 1 run return run function rlk:story/go {s:"g"}
function rlk:flow/op/black/on {k:3,in:12}
