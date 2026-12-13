# @s = 플레이어 (room/fall/player 의 첫 줄: 사망 연출 중). 쓰러지는 몸이 낙사 구간으로 떨어짐: 피해 없이 안전한 자리로 올리고 거기서 계속 쓰러져 있는다
execute as @e[tag=rlk_av,limit=1] at @e[tag=rlk_safe,limit=1] run tp @s ~ ~ ~
execute as @e[tag=rlk_av,limit=1] run data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute as @e[tag=rlk_av,limit=1] run function rlk:player/death/pin_set
