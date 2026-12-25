# FN-cam (12-24f): 화면 그대로 풀리는 길 2 (@s = 플레이어, 방금 관전이 풀림; 실행 자리 = 아바타의 발밑, 실행 방향 = 장면의 마지막 화면의 방향): 그 방향을 보며 받침에 앉는다.
# 웅크리고 있으면 바닐라가 내려 버리므로 앉히지 않는다(view/ride_tick 이 이어서 처리). 탑승 안내 글은 빈 액션바로 지운다.
tp @s ~ ~2.25625 ~ ~ ~
execute unless predicate rlk:in_sneak run function rlk:view/ride_mount
title @s actionbar ""
