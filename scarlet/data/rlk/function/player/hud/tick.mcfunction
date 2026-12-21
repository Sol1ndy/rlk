# 액션바 HUD (@s = 플레이어, 매 틱): HP 바 (scarlet/ 팩: 원소 에너지 · 골드 · 주사위 없음. 닷지는 충전 없이 재사용 대기만 있어 게이지가 없다, 전투 개편 C)
# 다른 액션바 안내가 떠 있는 동안(hudHold)은 덮어쓰지 않음
execute if score @s hudHold matches 1.. run return run scoreboard players remove @s hudHold 1
# HP 바의 찬 칸 수 #hpN = 올림(현재 체력 × #hudHpSeg / 최대 체력). 바뀔 때만 다시 조립
scoreboard players operation #hpN tmp = @s curHealth
scoreboard players operation #hpN tmp *= #hudHpSeg tmp
scoreboard players operation #hpN tmp += @s maxHealth
scoreboard players remove #hpN tmp 1
scoreboard players operation #hpN tmp /= @s maxHealth
execute if score #hpN tmp matches ..-1 run scoreboard players set #hpN tmp 0
execute if score #hpN tmp > #hudHpSeg tmp run scoreboard players operation #hpN tmp = #hudHpSeg tmp
execute unless score #hpN tmp = @s hpKey run function rlk:player/hud/hp_build
# ❤ [HP 바] 현재/최대
title @s actionbar [{"text":"❤ ","color":"#E06A5A"},{"nbt":"hp","storage":"rlk:hud","interpret":true},{"text":" "},{"score":{"name":"@s","objective":"curHealth"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"@s","objective":"maxHealth"},"color":"gray"}]
