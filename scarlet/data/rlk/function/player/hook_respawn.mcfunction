# 부활 시 추가 처리 지점 (@s = 플레이어; player/on_respawn — 사망 공간의 「돌아가기」(player/death/finish) 또는 바닐라 부활)
# 베타 스킬 · 넉다운의 상태를 비우고 에너지는 0 부터
function rlk:player/sk/respawn
# 보스 전투 중에 쓰러짐: 전투를 접는다(몸 · 보조 엔티티 · 보스바 · 경기장 정리; 처치가 아니므로 flow/on_clear 는 돌지 않음)
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
# 흐름(로비 · 다시 하기 · 실패 화면)은 흐름 레인의 것: flow/on_death
function rlk:flow/on_death
# flow/on_death 가 플레이어를 옮기지 않았으면 사망 공간에 남기지 않는다: 죽은 자리(rlk:death ret)로, 그것도 모르면 경기장의 시작 자리로
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:player/death/out
