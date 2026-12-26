# 이 틱에 놓인 것을 무대에 맞춘다 (@s = 플레이어; settings/room/p2 · p3 의 끝: 스킬의 시계와 이펙트가 모두 끝난 뒤, 클라이언트에 보내지기 전)
# 카메라를 보는 카드: 진짜 카메라는 포인터를 따라 돈다. 렌즈의 눈을 보게 돌려 붙박는다(카드마다 한 번)
execute as @e[type=minecraft:text_display,tag=rlk_sk_fx,tag=!rlk_shk] run function rlk:settings/room/sk/card
# 붉게 달아오른 몸의 윤곽선은 다른 셰이더가 엉뚱한 자리에 그린다: 끈다
execute if score @s pmRed matches 2 as @e[type=minecraft:item_display,tag=rlk_pm] run data modify entity @s Glowing set value 0b
# 칼은 등에 메지 않는다
scoreboard players set @s pmShT 100
# 바닥의 그림자. 템페스트에서 몸이 사라져 있는 동안(28 ~ 59틱)은 그림자도 없다(쪽을 넘기면 settings/room/sk/home 이 되돌린다)
execute at @e[tag=rlk_av,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_wd_sh] ~ 196.0 ~
execute if score #id sk matches 8 if score #t sk matches 28 run data modify entity @e[type=minecraft:item_display,tag=rlk_wd_sh,limit=1] view_range set value 0f
execute if score #id sk matches 8 if score #t sk matches 60 run data modify entity @e[type=minecraft:item_display,tag=rlk_wd_sh,limit=1] view_range set value 4f
# 글쇠: 네 틱 동안 눌려 있다가 올라온다
execute if score #wkC tmp matches 1.. run scoreboard players set #wkK tmp 3
execute if score #wkC tmp matches ..0 if score #wkK tmp matches 1.. run scoreboard players remove #wkK tmp 2
execute if score #wkK tmp matches ..-1 run scoreboard players set #wkK tmp 0
execute if score #wkC tmp matches 1.. run scoreboard players remove #wkC tmp 1
function rlk:settings/room/sk/say
