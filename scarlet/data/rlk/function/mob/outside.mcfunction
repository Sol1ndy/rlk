# round Z (lane ZE). @s = 팩의 공간(tick.mcfunction 의 상자) 밖에 있는 rlk_mob: 예전 버전이 몹으로 만든 월드의 동물 · 몬스터(또는 상자 밖으로
# 나간 몹). 보통 생명체로 되돌린다: 바닐라 체력 · 넉백 저항 · 추적 거리의 기본값, 팩의 스코어, 태그. 머리 위 체력바는 다음 틱의
# mob/hb_cleanup 이, 클릭 실드는 combat/mshield_tick 이 주인 없는 것으로 치운다.
attribute @s minecraft:max_health base reset
attribute @s minecraft:knockback_resistance base reset
attribute @s minecraft:follow_range base reset
scoreboard players reset @s
team leave @s
tag @s remove rlk_mob
