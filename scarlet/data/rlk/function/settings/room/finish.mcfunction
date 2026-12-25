# 흰 방의 끝 (@s = 플레이어): 나갈 때의 하얀 화면 아래에서, 그리고 이어 갈 수 없는 모든 때(/reload · 다시 접속 · 밖에서 되살림 · 밖으로 옮김 · rlk:reset · 둘째 플레이어)에.
# 체력 · 에너지 · 진행 · 관문은 손대지 않았으므로 그대로 이어진다(player/on_respawn 을 부르지 않는다: 그것은 에너지를 비우고 flow/on_death 를 돌린다)
scoreboard players operation #wdWas tmp = @s dthP
function rlk:settings/room/clean
# 들어가던 중(아직 그 자리에 있다): 화면만 걷는다
execute if score #wdWas tmp matches 5 run return run title @s times 0 0 10
scoreboard players set @s dead 0
# 아직 방이면 들어오던 자리로(보던 쪽도). 밖으로 옮겨졌으면 아바타를 그 자리로
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] if data storage rlk:skin ret.x run function rlk:settings/room/ret with storage rlk:skin ret
function rlk:view/sync
# /reload 뒤 첫 틱에는 아바타가 없다: 이 틱에 만든다(player/death/finish 와 같은 까닭)
execute unless score @s devMode matches 1 unless entity @e[tag=rlk_av,limit=1] at @s if loaded ~ ~ ~ run function rlk:view/new
function rlk:view/input_stale
# 돌아간 자리가 하얀 화면에서 밝아진다: 청크가 다시 오는 동안 8틱은 하얗다
title @s subtitle ""
function rlk:settings/room/white {in:0,stay:8,out:15}
scoreboard players set @s ttlT 0
scoreboard players set @s vBig 27
