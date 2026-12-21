# @s = 몹 (mob/tick): 전경 바의 폭이 바뀜 → 디스플레이에 쓰고 쓴 값을 기억
scoreboard players operation @s hbW = #w tmp
execute on passengers if entity @s[tag=rlk_hb_fg] store result entity @s transformation.scale[0] float 0.01 run scoreboard players get #w tmp
