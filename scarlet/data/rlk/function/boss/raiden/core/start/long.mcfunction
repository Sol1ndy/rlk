# 패턴 3 길어지는 찌르기(@s = 몸): long 을 튼다
scoreboard players add #rh rdm 1
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btOn tmp 0
function rlk:boss/raiden/rig/play/long
function rlk:boss/raiden/p/long/start
