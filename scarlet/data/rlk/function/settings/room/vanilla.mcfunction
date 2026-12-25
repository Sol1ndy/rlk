# 흰 방에 있는 동안 진짜로 죽음(/kill · 공허; @s = 플레이어; settings/room/hp): 방을 접고 바닐라의 길로(player/death/vanilla 와 같다: 부활하면 player/on_respawn)
function rlk:settings/room/clean
title @s clear
scoreboard players set @s vBig 0
scoreboard players set @s dead 1
