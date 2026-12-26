# 패턴 7 끌고 달려오기(@s = 몸): drag 을 튼다
scoreboard players set #rh rdm 0
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btOn tmp 0
function rlk:boss/raiden/rig/play/drag
function rlk:boss/raiden/p/drag/start
