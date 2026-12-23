# scarlet/ 팩: 스킬 · 폭발 · 원소 에너지가 없다. 회복만 한다(공격 쿨다운 · 회피 쿨다운 0)
scoreboard players operation @s curHealth = @s maxHealth
scoreboard players set @s atkCD 0
scoreboard players set @s dashCool 0
function rlk:player/en/full
tellraw @s [{"text":"[테스트] ","color":"gold"},{"text":"체력과 재사용 대기를 채웠습니다.","color":"gray"}]
