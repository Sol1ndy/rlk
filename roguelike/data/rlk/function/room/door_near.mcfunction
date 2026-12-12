# @s = 닫힌 문(검은 콘크리트 · dst 1 · dvis 1), at @s, 전투 중이 아니고 플레이어 몸이 9칸 안 (room/tick, 매 틱)
# round Z: 구역 건설(블록 수천 개)을 문이 열리는 한 틱에 몰지 않는다. 9칸 안에 들어서면 건너편 구역을 한 틱에 한 조각씩 미리 짓기 시작하고
# (문은 닫힌 채: 벽 10칸과 검은 문 뒤라 보이지 않는다), 2.6칸 안에서 다 지어져 있으면 예전과 같은 순간에 문이 열린다.
# 9칸 = 2.6칸 + 가장 큰 구역의 조각 수(12) × 전투 밖 달리기 속도(약 0.43칸/틱) + 여유. 닷지로 먼저 닿으면 남은 조각이 끝나는 틱에 열린다.
execute unless entity @s[tag=rlk_dpb] run function rlk:room/door_pre
execute if entity @e[tag=rlk_body,distance=..2.6] run function rlk:room/door_reveal
