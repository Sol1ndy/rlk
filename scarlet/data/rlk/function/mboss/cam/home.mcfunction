# FN-cam (12-24f): @s = 장면의 마지막 움직임을 하는 카메라, 실행 자리와 방향 = 배우의 발밑(무대 표식). 컷신이 끝난 바로 다음에 플레이어가 보게 되는 화면의 자리에
# 놓는다: 받침에 앉은 눈(발밑에서 2.25625칸 위)에서 3.5칸 뒤, 5.625도 아래를 본다. 방향은 격자에 맞춘 것이고(mboss/cam/fix) 자리도 그 방향으로
# 구한다: 무대의 방향 그대로 구하면 격자와 어긋난 만큼 화면이 튄다. 표식 하나가 그 자리(발밑)와 방향을 풀릴 때까지 지닌다.
tp @s ~ ~ ~ ~ 5.625
function rlk:mboss/cam/fix
execute positioned ~ ~2.25625 ~ rotated as @s run tp @s ^ ^ ^0.5
kill @e[type=minecraft:marker,tag=rlk_mb_camp]
summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_mb_camp"]}
execute rotated as @s run tp @e[type=minecraft:marker,tag=rlk_mb_camp,limit=1] ~ ~ ~ ~ ~
