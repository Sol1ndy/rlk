# '돌아가기'의 결과 (@s = 플레이어; 검은 화면 아래. /reload · 다시 접속 · 방의 청크 없음 · 사망 공간에서 밖으로 옮겨짐도 여기로 마무리)
# 예전에 죽었다가 부활한 뒤와 같은 상태로: player/on_respawn(dead 0 · 체력 · 시점 맞춤) → player/hook_respawn 이 진행 중인 홍련 전투를
# 정리하고(보상 · 훅 없음) 흐름 훅 rlk:flow/on_death 를 부른다. 그 뒤에도 사망 공간에 있으면 player/death/out 이 경기장 시작 자리로 옮긴다.
# #dthFin tmp 1 인 동안: 이 길에서 온 것(흐름 레인이 큰 제목을 띄우지 않게 읽을 수 있음)
scoreboard players set #dthFin tmp 1
function rlk:player/death/cleanup
function rlk:player/on_respawn
scoreboard players set #dthFin tmp 0
# 제목 줄: 돌아간 자리가 검은 화면에서 밝아진다. 테스트 패배 함수가 보낸 큰 제목 · 아랫줄도 이 길에서는 검은 화면으로 덮어 띄우지 않는다(채팅 줄은 그대로).
# 다 밝아질 때까지 제목 줄은 연출의 것(vBig), 그 뒤 조준점이 돌아온다
title @s subtitle ""
function rlk:player/death/fade_in
scoreboard players set @s ttlT 0
scoreboard players operation @s vBig = #dthIn tmp
scoreboard players add @s vBig 4
