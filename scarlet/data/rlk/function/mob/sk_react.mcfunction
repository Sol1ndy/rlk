# 스킬에 맞은 작은 적 (@s = 적, at @s; combat/apply 의 끝, #skillDmg 1 · 아직 살아 있음 · 보스 아님): 치던 것을 끊고 밀려난다. #skDown tmp 1 이면 넘어진다
# (버스트 스킬의 강제 넉다운 2 도 같다: 작은 적에게는 넉다운을 거절하는 틱이 없다). 이미 넘어져 있으면 그대로다
execute if entity @s[tag=rlk_mb_aux] run return 0
execute if score @s flTk matches 1.. run function rlk:mob/sk_cancel
execute if score @s kdT matches 1.. run return 0
execute if score #skDown tmp matches 1.. run return run function rlk:mob/kd/start
scoreboard players set @s stunT 8
execute unless score #kb sk matches 1.. run return 0
scoreboard players operation #hitKb tmp = #kb sk
execute if entity @e[tag=rlk_body,limit=1] run function rlk:mob/knock
