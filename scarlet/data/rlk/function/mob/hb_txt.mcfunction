# @s = 몹 (mob/tick): 체력 숫자(H/maxH)가 바뀜 → 글자를 다시 쓰고 쓴 값을 기억
scoreboard players operation @s hbH = #h tmp
scoreboard players operation @s hbM = #mh tmp
execute store result storage rlk:hb h int 1 run scoreboard players get #h tmp
execute store result storage rlk:hb mh int 1 run scoreboard players get #mh tmp
execute on passengers if entity @s[tag=rlk_hb_num] run function rlk:mob/hb_num with storage rlk:hb
