# 타격 하나가 끝남: 한 번 쓰는 값을 비운다(평타와 진짜 피해가 이 값을 물려받지 않게)
kill @e[tag=rlk_melee_origin]
function rlk:combat/clear_atkflags
scoreboard players set #kb sk 0
scoreboard players set #sh sk 0
scoreboard players set #bl sk 0
scoreboard players set #mk sk 0
scoreboard players set #dn sk 0
