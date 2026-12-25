# Order matters: a bar made visible later is drawn below the others.
bossbar set rlk:mboss players @a[tag=player]
bossbar set rlk:mboss_state players @a[tag=player]
bossbar set rlk:mboss_sub players @a[tag=player]
bossbar set rlk:mboss visible true
bossbar set rlk:mboss_state visible true
bossbar set rlk:mboss_sub visible true
# 컷신의 건너뛰기 표시(view/skip/**)가 떠 있으면 다시 맨 아랫줄로: 위의 세 줄을 밀지 않는다
execute if score #spS sk matches 1.. run bossbar set rlk:skip visible false
execute if score #spS sk matches 1.. run bossbar set rlk:skip visible true
scoreboard players set #mbBar mb 1
