# FN-cam (12-24f): 화면 그대로 풀리는 길 2 (@s = 플레이어, 방금 관전이 풀림; 실행 자리 = 아바타의 발밑, 실행 방향 = 장면의 마지막 화면의 방향): 그 방향을 보며 받침에 앉는다.
# 웅크리기 입력(버스트 키, 예전 키 설정에서는 스페이스)이 있으면 바닐라가 내려 버리므로 여기서는 앉히지 않는다: 그 틱의 끝에 view/seat_again 이 앉힌다. 탑승 안내 글은 빈 액션바로 지운다.
tp @s ~ ~2.25625 ~ ~ ~
execute unless score #kN view matches 1 run function rlk:view/ride_mount
title @s actionbar ""
