execute if score @s dashUpN matches 1.. run return 0
scoreboard players set #dblk tmp 0
$execute if score @s dashDZ matches 1.. positioned ~ ~1 ~$(dz) run function rlk:player/dash_chk_zp
$execute if score @s dashDZ matches ..-1 positioned ~ ~1 ~$(dz) run function rlk:player/dash_chk_zn
$execute if score #dblk tmp matches 0 run tp 524c4b50-4d52-4947-8000-000000000030 ~ ~1 ~$(dz)
execute if score #dblk tmp matches 0 run scoreboard players set @s dashUpN 1
