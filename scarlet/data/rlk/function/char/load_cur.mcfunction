# 지금 입은 스킨(#skin opt: 1 라피 · 2 2B · 3 이브; 고르는 곳 settings/skin/set)의 값을 저장소 rlk:chars cur 와 스코어로 (char/setup · char/select).
# k = 부품 모델의 폴더와 스킨 그림(rlk:player_motion/<k>/** · rlk:skin/<k>; tools/player_motion/cine/skin): 아바타 char/motion/spawn_at 과 컷신의 배우 char/cine/parts 가 읽는다.
# na1..na4 = 기본 공격 1~4타 계수(공격력의 %, 물리; combat/strike) · weapon = 칼 아이템(char/weapon_item): 셋이 같다
data modify storage rlk:chars cur set value {k:"rapi",na1:100,na2:100,na3:110,na4:140,weapon:{item:"minecraft:iron_sword",model:"minecraft:iron_sword"}}
execute if score #skin opt matches 2 run data modify storage rlk:chars cur.k set value "2b"
execute if score #skin opt matches 3 run data modify storage rlk:chars cur.k set value "eve"
# #charN tmp = 스킨의 번호: 서 있는 배우가 다른 스킨이면 다시 세운다(char/cine/spawn)
scoreboard players operation #charN tmp = #skin opt
execute store result score #na1 tmp run data get storage rlk:chars cur.na1
execute store result score #na2 tmp run data get storage rlk:chars cur.na2
execute store result score #na3 tmp run data get storage rlk:chars cur.na3
execute store result score #na4 tmp run data get storage rlk:chars cur.na4
# 이미 들고 있는 무기 아이템을 지워 다시 만들게 한다(/reload 때: 값이 바뀌었을 수 있다)
clear @a *[minecraft:custom_data~{rlk_ui:{role:"attack"}}]
