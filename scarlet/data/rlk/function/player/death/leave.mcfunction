# 살아서 돌아감 (@s = 플레이어): dead 가 0 이 된 뒤에 — 밖에서 되살림(rlk:fix · player/init; player/death/tick 이 알아챔). (scarlet/: 「각성」 부활은 없다)
# 연출을 접고, 사망 공간에 있었으면 죽은 자리(rlk:death ret)로 돌려보낸다. 런 · 테스트는 손대지 않았으므로 그대로 이어진다
scoreboard players operation #dthWas tmp = @s dthP
function rlk:player/death/cleanup
execute if score #dthWas tmp matches 2.. in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] if data storage rlk:death ret.x run function rlk:player/death/tp_ret with storage rlk:death ret
# 죽은 자리를 모르면(기억이 지워짐) 버튼 없는 방에 두지 않는다: 흐름(flow/on_death), 그래도 남아 있으면 경기장 시작 자리로(player/death/out)
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:flow/on_death
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:player/death/out
# 체력 0 으로 되살아난 채면(밖에서 dead 만 0 으로) 다음 틱에 다시 죽는다: 가득 채운다. 부른 쪽이 체력을 정했으면 그대로
execute if score @s curHealth matches ..0 run scoreboard players operation @s curHealth = @s maxHealth
title @s clear
scoreboard players set @s vBig 0
scoreboard players set #xh view 9
