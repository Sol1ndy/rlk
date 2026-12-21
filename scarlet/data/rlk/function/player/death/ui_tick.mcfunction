# 버튼 조준 (@s = 플레이어, at @s; 사망 공간에서 #dthBtn 틱부터 매 틱). 눈에서 시선 방향으로 레이(벽면 근처 5칸~8.2칸만) → #dthRay tmp 2 돌아가기 · 0 없음 (1 은 지운 「각성」 자리)
scoreboard players set #dthRay tmp 0
scoreboard players set #dthRayN tmp 0
execute anchored eyes positioned ^ ^ ^5 anchored feet run function rlk:player/death/ray
execute unless score #dthRay tmp = #dthHov tmp run function rlk:player/death/hover
# 개발자 모드: 인터랙션에 남은 좌클릭
execute as @e[type=minecraft:interaction,tag=rlk_dth_int,limit=1] if data entity @s attack run function rlk:player/death/int_click
