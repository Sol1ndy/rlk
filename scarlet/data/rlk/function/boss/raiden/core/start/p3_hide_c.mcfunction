# 패턴 42 엇박 (늦게)(@s = 몸): p3_hide_c 을 튼다
scoreboard players set #lf rdm 42
scoreboard players add #hdn rdm 1
scoreboard players set #hdl rdm 3
# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다
scoreboard players set #btRun tmp 1
function rlk:boss/raiden/rig3/play/p3_hide_c
function rlk:boss/raiden/p/p3_hide_c/start
