# 멀리서 휘청한 라이덴이 기다린다(@s = 몸, #ot 34): 플레이어가 3.6칸 안에 올 때까지, 길어야 60틱(#own) 같은 자세(14 ~ 34틱)를 되풀이한다. 그때부터 나머지 빈틈이 흐른다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches ..360 run return 0
execute if score #own rdm matches 60.. run return 0
scoreboard players remove @s rdRigT 20
scoreboard players remove #ot rdm 20
scoreboard players add #opn rdm 20
scoreboard players add #stg rdm 20
scoreboard players add #own rdm 20
