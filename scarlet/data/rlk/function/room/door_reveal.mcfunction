# @s = 닫힌 문(검은 콘크리트), 플레이어가 2.6칸 안 (room/door_near) → 건너편 구역을 (마저) 짓고 문을 연다
scoreboard players operation #za tmp = @s da
scoreboard players operation #zc tmp = @s db
# round Z: 미리 짓는 중이면(rlk_zpb) 마지막 조각이 끝날 때까지 기다린다(한 틱에 한 조각). 다 지어져 있으면 zone_build 는 상태 · 문만 바꾼다
execute as @e[tag=rlk_zone,tag=rlk_zpb,scores={zst=0}] if score @s zid = #za tmp run return 0
execute as @e[tag=rlk_zone,tag=rlk_zpb,scores={zst=0}] if score @s zid = #zc tmp run return 0
execute as @e[tag=rlk_zone,scores={zst=0}] if score @s zid = #za tmp run function rlk:room/zone_build
execute as @e[tag=rlk_zone,scores={zst=0}] if score @s zid = #zc tmp run function rlk:room/zone_build
execute unless score #k8 snd matches 1 run function rlk:snd/f8
execute unless score #k9 snd matches 1 run function rlk:snd/f9
