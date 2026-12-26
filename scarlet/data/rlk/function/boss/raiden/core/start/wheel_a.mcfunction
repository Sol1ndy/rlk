# 패턴 4 물레(@s = 몸): wheel_a 을 튼다
scoreboard players add #rh rdm 1
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btOn tmp 0
function rlk:boss/raiden/rig/play/wheel_a
function rlk:boss/raiden/p/wheel_a/start
