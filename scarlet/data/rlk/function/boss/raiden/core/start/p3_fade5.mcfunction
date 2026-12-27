# 패턴 55 사라지는 박자 5(@s = 몸): p3_fade5 을 튼다
function rlk:mboss/music/stop
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig3/play/p3_fade5
function rlk:boss/raiden/p/p3_fade5/start
