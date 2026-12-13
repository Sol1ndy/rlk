# @s = 플레이어 (player/death/hp_hold): 사망 연출 중에 진짜로 죽음(/kill · 공허). 연출을 접는다 — 아바타는 다시 '몸', 사망 공간의 UI · 자세 · 잠금 없음,
# 제목 줄 비움. dead 1 은 그대로라 다음 틱부터 player/health_tick 이 예전과 같이 돈다(사망 화면 동안 대기 → 부활한 틱에 player/on_respawn)
function rlk:player/death/cleanup
title @s clear
scoreboard players set @s vBig 0
scoreboard players set @s dead 1
