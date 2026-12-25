# 왼쪽 버튼을 누르고 있나 (@s = 플레이어; settings/room/p2). 누르고 있는 동안 신호(settings/room/hit → #wdSt 1)가 틱마다 온다: 손의 아이템이 틱마다 달라져
# 클라이언트가 방벽 누르기를 매번 새로 시작하기 때문이다. 서버와 클라이언트의 박자가 어긋나면 한두 틱이 빈다 → 세 틱이 비어야 놓은 것이다.
# #wdGap = 마지막 신호에서 지난 틱, #wdG = 1 스킨을 잡고 있다 · 2 막 놓았다(그 뒤 네 틱: 다시 오는 신호는 같은 잡기다) · 0
execute if score #wdGap tmp matches ..98 run scoreboard players add #wdGap tmp 1
execute if score #wdSt tmp matches 1 run function rlk:settings/room/held
execute if score #wdG tmp matches 1 if score #wdGap tmp matches 3.. run function rlk:settings/room/let
execute if score #wdG tmp matches 2 if score #wdGap tmp matches 7.. run scoreboard players set #wdG tmp 0
