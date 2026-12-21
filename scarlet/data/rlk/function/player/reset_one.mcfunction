# @s = 플레이어. 개인 리셋(rlk:reset): 캐릭터 · 스탯 · 체력을 처음 상태로
function rlk:char/select
function rlk:player/init
clear @s
scoreboard players operation @s curHealth = @s maxHealth
