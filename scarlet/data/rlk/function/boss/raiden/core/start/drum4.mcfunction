# 패턴 14 북 4(@s = 몸): p2_drum4 을 튼다
scoreboard players add #dtr rdm 1
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig2/play/p2_drum4
function rlk:boss/raiden/p/drum4/start
