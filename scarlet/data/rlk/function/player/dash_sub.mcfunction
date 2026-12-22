# 닷지 서브스텝 (@s = 플레이어, macro: dx/dz = 이번 서브스텝의 이동). 몸 대신 도우미 표식(player/shift/on)을 x → z 순서로 축을 나눠 옮긴다
scoreboard players set #dstop tmp 0
# x
scoreboard players set #dblk tmp 0
$execute if score @s dashDX matches 1.. at 524c4b50-4d52-4947-8000-000000000030 positioned ~$(dx) ~ ~ run function rlk:player/dash_chk_xp
$execute if score @s dashDX matches ..-1 at 524c4b50-4d52-4947-8000-000000000030 positioned ~$(dx) ~ ~ run function rlk:player/dash_chk_xn
$execute if score #dblk tmp matches 0 at 524c4b50-4d52-4947-8000-000000000030 run tp 524c4b50-4d52-4947-8000-000000000030 ~$(dx) ~ ~
$execute if score #dblk tmp matches 1 at 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/dash_up_x {dx:$(dx)}
scoreboard players operation #dstop tmp += #dblk tmp
# z (x 를 옮긴 뒤의 자리에서)
scoreboard players set #dblk tmp 0
$execute if score @s dashDZ matches 1.. at 524c4b50-4d52-4947-8000-000000000030 positioned ~ ~ ~$(dz) run function rlk:player/dash_chk_zp
$execute if score @s dashDZ matches ..-1 at 524c4b50-4d52-4947-8000-000000000030 positioned ~ ~ ~$(dz) run function rlk:player/dash_chk_zn
$execute if score #dblk tmp matches 0 at 524c4b50-4d52-4947-8000-000000000030 run tp 524c4b50-4d52-4947-8000-000000000030 ~ ~ ~$(dz)
$execute if score #dblk tmp matches 1 at 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/dash_up_z {dz:$(dz)}
scoreboard players operation #dstop tmp += #dblk tmp
# 두 축이 다 막혔으면 닷지 끝
execute if score #dstop tmp matches 2.. run scoreboard players set @s dashMoveT 0
