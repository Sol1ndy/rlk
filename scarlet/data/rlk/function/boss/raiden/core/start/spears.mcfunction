# 패턴 18 번개 창 다섯, 내려찍기(@s = 몸): p2_spears 을 튼다
scoreboard players set #lf rdm 18
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig2/play/p2_spears
function rlk:boss/raiden/p/spears/start
