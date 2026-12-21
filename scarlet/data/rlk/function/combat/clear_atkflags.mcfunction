# 공격 플래그 초기화 (기본공격 외 경로에서 combat/apply 호출 전에 실행). 이후 필요한 값만 다시 설정
scoreboard players set #skillDmg tmp 0
scoreboard players set #elem tmp 0
# 진짜 피해(mboss/true_hit): 보정 없이 그대로
scoreboard players set #trueDmg tmp 0
