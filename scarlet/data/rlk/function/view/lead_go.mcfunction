# @s = 방금 세운 표식 (view/lead_put; 같은 틱에 지운다)
data modify entity @s Pos set from storage rlk:pos q
execute at @s run function rlk:view/lead_chk
execute if score #lb view matches 0 run data modify entity @e[tag=rlk_av,limit=1] Pos set from storage rlk:pos q
execute if score #lb view matches 0 run scoreboard players set #lok view 1
kill @s
