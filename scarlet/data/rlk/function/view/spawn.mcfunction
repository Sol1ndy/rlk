# 아바타·카메라 받침·조준점 만들기 (@s = 플레이어, at @s = 아바타가 설 자리)
execute as @e[tag=rlk_av] run function rlk:view/av_drop
kill @e[tag=rlk_view]
scoreboard players add #avId view 1
# 아바타 = 아무것도 보이지 않는 마네킹(투명한 스킨 rlk:skin/blank, 빈손). 움직이고 맞는 몸이고, 보이는 모습은 그 위에 탄 리그(char/motion)다.
# 땅의 그림자는 이 마네킹의 것. 첫 1초는 투명 효과도 건다(클라이언트가 스킨을 읽기 전에 기본 스킨이 스치지 않게)
summon minecraft:mannequin ~ ~ ~ {Tags:["rlk_view","rlk_av","rlk_body","rlk_pet","rlk_avnew"],hide_description:1b,profile:{model:"slim",texture:"rlk:skin/blank"}}
effect give @e[tag=rlk_avnew,limit=1] minecraft:invisibility 1 0 true
execute rotated as @s as @e[tag=rlk_avnew] run rotate @s ~ 0
scoreboard players operation @e[tag=rlk_avnew] avId = #avId view
# 바닐라 체력 1024 고정(맞았는지 감지만 함. 실제 체력은 플레이어의 curHealth) / 낙하 피해 없음
attribute @e[tag=rlk_avnew,limit=1] minecraft:max_health base set 1024
attribute @e[tag=rlk_avnew,limit=1] minecraft:fall_damage_multiplier base set 0
attribute @e[tag=rlk_avnew,limit=1] minecraft:step_height base set 0.6
data modify entity @e[tag=rlk_avnew,limit=1] Health set value 1024f
execute positioned ~ ~1.62 ~ positioned ^ ^ ^6 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_view","rlk_aim"]}
# 진짜 플레이어: 투명 · 중력 없음 · 몹과 같은 팀(몹이 진짜 플레이어를 노리지 않게)
effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:gravity base set 0
# 아바타가 떨어진 높이는 타고 있는 진짜 플레이어에게도 낙하 피해로 온다: 피해는 어차피 지우지만 화면이 기울고 다치는 소리가 나므로 처음부터 받지 않는다
attribute @s minecraft:fall_damage_multiplier base set 0
# 바닐라 3인칭(F5)을 눌러도 카메라가 물러나지 않게
attribute @s minecraft:camera_distance base set 0
team join rlk_cam @s
team join rlk_stun @e[tag=rlk_av]
team join rlk_cam @e[tag=rlk_mob]
# 이미 나와 있는 몹의 어그로를 아바타로
execute as @e[tag=rlk_mob] run damage @s 0 minecraft:generic by @e[tag=rlk_avnew,limit=1]
tag @e[tag=rlk_avnew] remove rlk_avnew
