# 칼을 오른쪽 앞 위로 뻗은 자세(베타 4 의 13틱을 빌린다: 날의 가운데가 검은 손에서 0.25칸)로 2틱에 가서 멎는다
scoreboard players set @s pmHs 16
function rlk:char/motion/c/sk4/f/13
execute as @e[type=minecraft:item_display,tag=rlk_pm] run data merge entity @s {interpolation_duration:2}
