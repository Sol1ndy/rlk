# 새 자리 표시 몹 (@s = 몹, at @s; 소환한 틱): 세대, 체력(mob/hp_init 이 mhp0 을 씀), 타격 시계(첫 20틱 쉼), 몸 쪽을 봄
# (summon 은 회전을 물려받지 않음)
tag @s remove rlk_fl_new
scoreboard players operation @s flGn = #flGen fl
execute if entity @s[tag=rlk_fl_dm] run scoreboard players operation @s flGn = #flDg fl
scoreboard players set @s flTk -20
execute if entity @s[tag=rlk_fl_ch] run scoreboard players set @s mhp0 60
execute if entity @s[tag=rlk_fl_ch] run scoreboard players operation @s flSd = #flSdN fl
execute if entity @s[tag=rlk_fl_ch] run scoreboard players add #flSdN fl 1
scoreboard players set @s flCt 0
# 수련 검객: 신호를 두세 번은 보고 쓰러지게(120 이면 한 번 베고 쓰러졌다). 우두머리: 퍼펙트 패링 4번(보통 등급의 4칸)이 나올 만큼 오래 버틴다
execute if entity @s[tag=rlk_fl_tr] run scoreboard players set @s mhp0 240
execute if entity @s[tag=rlk_fl_el] run scoreboard players set @s mhp0 900
execute if entity @s[tag=rlk_fl_dm] run scoreboard players set @s mhp0 200
execute facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
