# MX 자광 십자참 (p_ghost.py): pattern tick 0 (@s = the body, at it). Clock #pt hr.
scoreboard players set #done hr 0
function rlk:mboss/mv/face
execute unless score #mx_pre hr matches -1 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ if entity @s[distance=..6] at @s run return run function rlk:boss/scarlet/p/mx/retreat
scoreboard players set #mx_pre hr 0
function rlk:boss/scarlet/rig/play/mx
