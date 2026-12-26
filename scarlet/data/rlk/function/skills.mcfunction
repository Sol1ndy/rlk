# 스킬 설명 화면 (사용: /function rlk:skills). 채팅의 [ 여기 ] 를 누른 것과 같다: 흰 방에서 아바타가 스킬을 되풀이해 보인다(settings/room/start_sk). 방 안에서 다시 부르면 나간다
execute unless data storage rlk:config {installed:1b} run return 0
execute as @a[tag=player,limit=1] at @s run function rlk:settings/room/start_sk
