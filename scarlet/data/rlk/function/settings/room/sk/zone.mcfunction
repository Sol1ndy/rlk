# 포인터가 무엇 위에 있나 → #wdHz tmp: 2 × · 3 왼쪽 화살표 · 4 오른쪽 화살표 · 11 ~ 18 마름모 · 0 없음 (settings/room/sk/act). 자리는 그림(tools/build_skill_room.py)과 맞아야 한다(그 생성기가
# 견준다): 1 = 화면 높이의 1/6370
scoreboard players set #wdHz tmp 0
execute if score #ptY tmp matches -1475..295 if score #ptX tmp matches ..-3244 run scoreboard players set #wdHz tmp 3
execute if score #ptY tmp matches -1475..295 if score #ptX tmp matches 3244.. run scoreboard players set #wdHz tmp 4
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches -690..-538 run scoreboard players set #wdHz tmp 11
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches -537..-384 run scoreboard players set #wdHz tmp 12
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches -383..-231 run scoreboard players set #wdHz tmp 13
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches -230..-77 run scoreboard players set #wdHz tmp 14
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches 77..230 run scoreboard players set #wdHz tmp 15
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches 231..383 run scoreboard players set #wdHz tmp 16
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches 384..537 run scoreboard players set #wdHz tmp 17
execute if score #ptY tmp matches -2690..-2407 if score #ptX tmp matches 538..690 run scoreboard players set #wdHz tmp 18
execute if score #ptY tmp matches ..-2228 if score #ptX tmp matches 3491.. run scoreboard players set #wdHz tmp 2
execute if score #wdHz tmp matches 1.. unless score #wdHz tmp = #wdHw tmp unless score #k16 snd matches 1 run function rlk:snd/f413
# 켜지고 꺼지는 정도 0 ~ 3 (세 틱에 걸쳐). 마름모는 하나씩만: 다른 것으로 옮기면 그것이 처음부터 켜진다(#wkHd 몇째)
execute if score #wdHz tmp matches 11..18 unless score #wdHz tmp = #wdHw tmp run scoreboard players set #wkHe tmp 0
execute if score #wdHz tmp matches 11..18 run scoreboard players operation #wkHd tmp = #wdHz tmp
execute if score #wdHz tmp matches 11..18 run scoreboard players remove #wkHd tmp 11
scoreboard players operation #wdHw tmp = #wdHz tmp
execute if score #wdHz tmp matches 11..18 if score #wkHe tmp matches ..2 run scoreboard players add #wkHe tmp 1
execute unless score #wdHz tmp matches 11..18 if score #wkHe tmp matches 1.. run scoreboard players remove #wkHe tmp 1
execute if score #wdHz tmp matches 2 if score #wdHx tmp matches ..2 run scoreboard players add #wdHx tmp 1
execute unless score #wdHz tmp matches 2 if score #wdHx tmp matches 1.. run scoreboard players remove #wdHx tmp 1
execute if score #wdHz tmp matches 3 if score #wdHl tmp matches ..2 run scoreboard players add #wdHl tmp 1
execute unless score #wdHz tmp matches 3 if score #wdHl tmp matches 1.. run scoreboard players remove #wdHl tmp 1
execute if score #wdHz tmp matches 4 if score #wdHr tmp matches ..2 run scoreboard players add #wdHr tmp 1
execute unless score #wdHz tmp matches 4 if score #wdHr tmp matches 1.. run scoreboard players remove #wdHr tmp 1
