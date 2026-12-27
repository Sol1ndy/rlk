# 패턴 34 던지고 따라가기(@s = 몸): p3_throw 을 튼다
scoreboard players set #lf rdm 34
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig3/play/p3_throw
function rlk:boss/raiden/p/p3_throw/start
