# '돌아가기'의 결과 (@s = 플레이어; 검은 화면 아래. /reload · 다시 접속 · 방의 청크 없음 · 사망 공간에서 밖으로 옮겨짐도 여기로 마무리)
# 예전에 죽었다가 부활한 뒤와 같은 상태로: player/on_respawn(dead 0 · 체력 · 원소 · 보호막 · 시점 맞춤) → player/hook_respawn 이 같은 우선순위로
# 나루카미 테스트 패배 / 보스 테스트 패배 / 런 실패(방 정리 · 캐릭터 초기화 · 로비) / 아무것도 아니면 로비.
# #dthFin tmp 1 인 동안: hook_respawn 의 '아무것도 아니면 로비' 줄이 돌고, run/fail 은 큰 제목 「런 실패」를 띄우지 않는다(채팅 줄은 그대로)
scoreboard players set #dthFin tmp 1
function rlk:player/death/cleanup
function rlk:player/on_respawn
scoreboard players set #dthFin tmp 0
# 제목 줄: 로비가 검은 화면에서 밝아진다. 테스트 패배 함수가 보낸 큰 제목 · 아랫줄도 이 길에서는 검은 화면으로 덮어 띄우지 않는다(채팅 줄은 그대로).
# 다 밝아질 때까지 제목 줄은 연출의 것(vBig), 그 뒤 조준점이 돌아온다
title @s subtitle ""
function rlk:player/death/fade_in
scoreboard players set @s ttlT 0
scoreboard players operation @s vBig = #dthIn tmp
scoreboard players add @s vBig 4
