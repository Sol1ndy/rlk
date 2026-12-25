# 캐릭터 매 틱 (@s = 플레이어). 스킨 셋은 그림만 다르다(char/load_cur): 스킨마다의 처리는 없다. 상태가 비었으면 초기화만
execute unless score @s comboStep matches 0.. run function rlk:char/player_init
