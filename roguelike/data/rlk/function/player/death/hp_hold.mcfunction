# 사망 연출 중의 체력 처리 (@s = 플레이어; player/health_tick 이 매 틱, 바닐라 체력을 읽지 않고). 체력은 0 에 두고 들어온 바닐라 피해는 버린다
# (바닐라 체력 1024 는 '맞았는지 감지'에만 쓰이므로 깎였으면 다시 채워 두기만 한다)
# 진짜 바닐라 사망(/kill · 공허: 통계 deathCount = hpDth)이면 연출을 접고 예전 길로: 부활 → player/on_respawn → player/hook_respawn
execute if score @s hpDth matches 1.. run return run function rlk:player/death/vanilla
execute if score @s hpDmg matches 1.. run effect give @s minecraft:instant_health 1 20 true
scoreboard players set @s hpDmg 0
scoreboard players set @s hpOk 0
scoreboard players set @s curHealth 0
