# (@s = 플레이어) 보낸다: 컷신에서는 대사만, 전투 중에는 HUD 와 한 줄로(player/hud/send)
scoreboard players set #tkR sk 0
execute if score @s hudHold matches 1.. run return run title @s actionbar {nbt:"d",storage:"rlk:talk",interpret:true}
function rlk:player/hud/send
