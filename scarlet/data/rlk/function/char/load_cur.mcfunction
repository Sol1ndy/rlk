# 선택된 캐릭터(rlk:chars cur)의 수치를 스코어로 (macro: id)
$data modify storage rlk:chars cur set from storage rlk:chars registry.$(id)
execute store result score #charN tmp run data get storage rlk:chars cur.n
execute store result score #na1 tmp run data get storage rlk:chars cur.na1
execute store result score #na2 tmp run data get storage rlk:chars cur.na2
execute store result score #na3 tmp run data get storage rlk:chars cur.na3
execute store result score #na4 tmp run data get storage rlk:chars cur.na4
# 설명이 바뀌었을 수 있으니 이미 들고 있는 무기 아이템을 지워 다시 만들게 한다(/reload 때)
clear @a *[minecraft:custom_data~{rlk_ui:{role:"attack"}}]
