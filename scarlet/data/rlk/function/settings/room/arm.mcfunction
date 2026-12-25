# 누르고 있기를 읽을 준비 (@s = 플레이어; settings/room/enter). 핫바 아홉 칸에 방의 구성 요소를 미리 단다: 칸을 바꾸며 눌러도 첫 신호를 놓치지 않는다.
# 마법 부여 rlk:hold 를 모르는 세계(데이터팩을 갈고 /reload 만 한 뒤: 레지스트리는 세계를 다시 열 때 읽는다)면 매크로가 실패한다 → #wdFb 1: 눈을 감싼 인터랙션으로 클릭만
data modify storage rlk:skin v set value {n:0}
scoreboard players set #wdOk tmp 0
execute store success score #wdOk tmp run function rlk:settings/room/item with storage rlk:skin v
scoreboard players set #wdFb tmp 0
execute if score #wdOk tmp matches 0 run scoreboard players set #wdFb tmp 1
execute if score #wdFb tmp matches 0 run function rlk:settings/room/item_all with storage rlk:skin v
