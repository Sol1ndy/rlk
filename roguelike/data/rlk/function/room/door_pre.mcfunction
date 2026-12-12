# @s = 닫힌 문 (room/door_near, 문마다 한 번): 건너편의 아직 안 지은 구역을 미리 짓기 목록에 올린다
tag @s add rlk_dpb
scoreboard players operation #za tmp = @s da
scoreboard players operation #zc tmp = @s db
execute as @e[tag=rlk_zone,scores={zst=0}] if score @s zid = #za tmp run function rlk:room/zone_pre
execute as @e[tag=rlk_zone,scores={zst=0}] if score @s zid = #zc tmp run function rlk:room/zone_pre
