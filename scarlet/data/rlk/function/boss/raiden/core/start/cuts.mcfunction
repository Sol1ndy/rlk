# 패턴 16 빠르게 네 번 베기(@s = 몸): p2_cuts 을 튼다
scoreboard players set #lf rdm 16
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig2/play/p2_cuts
function rlk:boss/raiden/p/cuts/start
