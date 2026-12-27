# 순간이동의 0틱(@s = 몸): blink.go 가 점수를 세우고 부른다
scoreboard players set #bk rdm 1
execute at @s run function rlk:boss/raiden/fx/snd/blink_out
execute if score #bkL rdm matches 5 run function rlk:boss/raiden/core/blink/pick
execute if score #bkS rdm matches 1 run function rlk:boss/raiden/core/blink/pick
