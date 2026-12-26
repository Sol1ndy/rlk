# 스킬 하나가 끝났다 (settings/room/sk/run): 버프를 보일 쪽이면 그 틱만큼 남기고(시계가 다 되면 진짜처럼 스러진다: player/sk/od/off), 아니면 쉰다. 다음 차례는 이 쪽의 다음 스킬
scoreboard players add #wkA tmp 1
execute if score #wkA tmp >= #wkN tmp run scoreboard players set #wkA tmp 0
scoreboard players set #wkS tmp 3
scoreboard players set #wkT tmp 0
execute if score #wkB tmp matches 1.. run scoreboard players set #wkS tmp 2
execute if score #wkB tmp matches 1.. run scoreboard players operation #od sk = #wkB tmp
