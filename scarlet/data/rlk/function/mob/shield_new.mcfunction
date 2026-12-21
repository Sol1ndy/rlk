# @s = 클릭 실드가 없는 몹, at @s (mob/shield_ensure): 실드 생성 + msid 연결 + 크기 + 생존 마킹
summon minecraft:interaction ~ ~ ~ {Tags:["rlk_mshield","rlk_mshield_new"],width:1.2f,height:2.2f,response:false}
scoreboard players operation @e[type=minecraft:interaction,tag=rlk_mshield_new,distance=..1,limit=1] msid = #mymid tmp
execute if entity @s[tag=rlk_cmbig] run data merge entity @e[type=minecraft:interaction,tag=rlk_mshield_new,distance=..1,limit=1] {width:1.5f,height:2.7f}
# 중간보스 몸체: 레지스트리 hit {w,h}
execute if entity @s[tag=rlk_mb_body] run function rlk:mboss/shield_size with storage rlk:mboss cur.hit
execute as @e[type=minecraft:interaction,tag=rlk_mshield_new,distance=..1] run function rlk:mob/shield_new_end
