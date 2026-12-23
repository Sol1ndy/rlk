# 슈퍼아머로 견딘 타격 (@s = 플레이어; player/hit_in): 피해(반: player/take_damage)와 피격음은 있지만 밀리지도 움찔하지도 넘어지지도 않는다
scoreboard players set #hitStr sk 0
execute as @e[tag=rlk_body,limit=1] at @s run function rlk:player/hit_fx
