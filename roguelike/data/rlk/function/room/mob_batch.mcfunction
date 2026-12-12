# 적 소환 한 묶음 (@s = 구역 표식, at @s; room/mob_wave 가 첫 묶음, room/combat_tick 이 다음 틱마다): 1챕터는 한 틱에 2마리,
# 2 · 3챕터는 한 틱에 한 무리(room/mob_summon 의 한 자리 = cm/c2 · cm/c3 의 무리 하나). 남은 수 = #mobLeft room
scoreboard players set #mobN tmp 2
execute if score #chapter room matches 2.. unless score #mobTmp room matches 1 run scoreboard players set #mobN tmp 1
scoreboard players operation #mobN tmp < #mobLeft room
scoreboard players operation #mobLeft room -= #mobN tmp
function rlk:room/mob_loop
