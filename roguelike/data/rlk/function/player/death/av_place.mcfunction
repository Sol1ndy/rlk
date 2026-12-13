# @s = 플레이어: 쓰러진 아바타를 사망 공간의 가운데에(플레이어 앞 4.3칸, 눈높이 근처, 카메라를 봄). 사망 자세(레인 DM)는 아바타를 따라온다.
# 발밑이 비어 있으므로 중력을 끈다. 이 공간에 있는 동안 아바타는 '몸'(rlk_body)이 아니다: 몸을 따라다니거나 몸 자리에서 도는 것들(아이템 소환물 ·
# 캐릭터 효과 · 몹의 조준 · 안전한 자리 표식)이 이 방으로 오지 않고, 몸이 없을 때의 예전 길(커스텀 몹은 멈춤, 보스는 dead 로 이미 멈춤)을 탄다.
# player/death/cleanup 이 되돌린다
execute as @e[tag=rlk_av,limit=1] in minecraft:overworld run tp @s 120.5 196.0 7.8 180 0
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
tag @e[tag=rlk_av] remove rlk_body
