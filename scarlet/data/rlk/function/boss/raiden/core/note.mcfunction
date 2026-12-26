# 퍼펙트로 막았다: 한 패턴 안에서 이어질 때마다 다음 음을 낸다 (8음까지)
scoreboard players add #pf rdm 1
scoreboard players add #nt rdm 1
execute if score #nt rdm matches 9.. run scoreboard players set #nt rdm 8
execute if score #nt rdm matches 1 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/1
execute if score #nt rdm matches 2 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/2
execute if score #nt rdm matches 3 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/3
execute if score #nt rdm matches 4 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/4
execute if score #nt rdm matches 5 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/5
execute if score #nt rdm matches 6 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/6
execute if score #nt rdm matches 7 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/7
execute if score #nt rdm matches 8 at @e[tag=rlk_body,limit=1] run function rlk:boss/raiden/fx/snd/note/8
# 2페이즈: 북의 마디가 아닌 패턴의 퍼펙트는 지금 북을 조금 깎는다(p2/tick 이 이 틱에 센다)
execute if score #ph rdm matches 4 unless score #pat rdm matches 11..15 run scoreboard players add #chip rdm 50
