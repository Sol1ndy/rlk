# 패턴 17 사라졌다가 옆에서 세 번(@s = 몸): p2_blinks 을 튼다
scoreboard players set #lf rdm 17
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig2/play/p2_blinks
function rlk:boss/raiden/p/blinks/start
