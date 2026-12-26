# 이 쪽의 스킬을 하나 시작한다 (@s = 플레이어; settings/room/sk/rest): 진짜 스킬의 시작 그대로다(player/sk/begin). 에너지는 부르는 쪽(player/sk/in/try)이 깎으므로 여기서는 들지 않는다.
# 무엇을 어떻게 쓰는지(#id sk · #wkF 추가타까지 · #wkH 누르고 있기 · #wkB 끝난 뒤 버프를 보일 틱 · #wkN 이 쪽의 스킬 수): settings/room/sk/g/act (tools/build_skill_room.py 의 표)
function rlk:settings/room/sk/g/act
scoreboard players set #st sk 0
scoreboard players set #wkS tmp 1
scoreboard players set #wkT tmp 0
scoreboard players set #wkG tmp 0
scoreboard players set #wkC tmp 4
function rlk:player/sk/begin
