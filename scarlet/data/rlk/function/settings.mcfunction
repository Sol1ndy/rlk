# 설정 (사용: /function rlk:settings). 채팅에 뜬 글을 누르면 고른다: 스킨 설정 = 흰 방(settings/room/**), 난이도는 그 자리에서 바뀐다(rlk:diff/set).
# 글을 누르면 클라이언트가 /trigger rlkSet 을 보내고, rlk:tick 의 한 줄이 settings/click 을 부른다. 흰 방 안에서 다시 부르면 고르지 않고 나간다
execute unless data storage rlk:config {installed:1b} run return 0
execute as @a[tag=player,limit=1] at @s run function rlk:settings/open
