# 캐릭터 매 틱 (@s = 플레이어). scarlet/ 팩: 루미네는 스킬 · 원소 에너지 · 캐릭터별 처리가 없다. 상태가 비었으면 초기화만
execute unless score @s comboStep matches 0.. run function rlk:char/player_init
