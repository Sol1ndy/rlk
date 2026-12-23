# (@s = 플레이어) 컷신 · 사망 공간에서는 빈 줄, 아니면 HUD 만
execute if score @s hudHold matches 1.. run return run title @s actionbar ""
execute if score @s dthP matches 2.. run return run title @s actionbar ""
function rlk:player/hud/send
