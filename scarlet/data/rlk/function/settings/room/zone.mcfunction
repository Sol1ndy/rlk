# 포인터가 무엇 위에 있나 → #wdHz tmp: 1 이름 · 2 × · 3 왼쪽 화살표(와 그쪽 스킨) · 4 오른쪽 · 5 가운데 스킨 · 0 없음 (settings/room/act). 자리는 그림(tools/build_skin_room.py)과
# 맞아야 한다(그 생성기가 견준다): 1 = 화면 높이의 1/11670. 잡고 있는 동안은 아무것도 켜지지 않는다. 넘기는 앞쪽 세 틱(새 이름이 뜨기 전)에는 이름을 누를 수 없다
scoreboard players set #wdHz tmp 0
execute if score #ptY tmp matches -5600..4200 if score #ptX tmp matches -3100..3100 run scoreboard players set #wdHz tmp 5
execute if score #ptY tmp matches -3200..3900 if score #ptX tmp matches ..-3151 run scoreboard players set #wdHz tmp 3
execute if score #ptY tmp matches -3200..3900 if score #ptX tmp matches 3151.. run scoreboard players set #wdHz tmp 4
execute if score #ptY tmp matches 4230..5110 if score #ptX tmp matches -1351..1351 unless score #wdSl tmp matches 1..4 run scoreboard players set #wdHz tmp 1
execute if score #ptY tmp matches ..-4084 if score #ptX tmp matches 6400.. run scoreboard players set #wdHz tmp 2
execute if score #wdG tmp matches 1..2 run scoreboard players set #wdHz tmp 0
# 켜지고 꺼지는 정도 0 ~ 3 (세 틱에 걸쳐)
execute if score #wdHz tmp matches 1..4 unless score #wdHz tmp = #wdHw tmp unless score #k16 snd matches 1 run function rlk:snd/f413
scoreboard players operation #wdHw tmp = #wdHz tmp
execute if score #wdHz tmp matches 1 if score #wdHn tmp matches ..2 run scoreboard players add #wdHn tmp 1
execute unless score #wdHz tmp matches 1 if score #wdHn tmp matches 1.. run scoreboard players remove #wdHn tmp 1
execute if score #wdHz tmp matches 2 if score #wdHx tmp matches ..2 run scoreboard players add #wdHx tmp 1
execute unless score #wdHz tmp matches 2 if score #wdHx tmp matches 1.. run scoreboard players remove #wdHx tmp 1
execute if score #wdHz tmp matches 3 if score #wdHl tmp matches ..2 run scoreboard players add #wdHl tmp 1
execute unless score #wdHz tmp matches 3 if score #wdHl tmp matches 1.. run scoreboard players remove #wdHl tmp 1
execute if score #wdHz tmp matches 4 if score #wdHr tmp matches ..2 run scoreboard players add #wdHr tmp 1
execute unless score #wdHz tmp matches 4 if score #wdHr tmp matches 1.. run scoreboard players remove #wdHr tmp 1
