# beat/st/lead · lead_go 의 매크로 {x, y, z, w} · st/lead_end 의 {0, 0, 0, 0} (@s = 보스의 몸, at @s): 리그의 부품과 칼의 빛을 몸에서 그만큼 떨어진 자리로(라이덴의 부품: rig2/lead 가 그때 서 있는 리그의 것을 옮긴다)
$execute unless entity @s[tag=rlk_mb_raiden] rotated ~$(w) 0 positioned ~$(x) ~$(y) ~$(z) run function rlk:boss/scarlet/rig/follow/all
execute unless entity @s[tag=rlk_mb_raiden] at 524c4b4d-4852-4400-8000-000000000000 run tp @e[type=minecraft:item_display,tag=rlk_hr_trr] ~ ~ ~ ~ ~
$execute if entity @s[tag=rlk_mb_raiden] rotated ~$(w) 0 positioned ~$(x) ~$(y) ~$(z) run function rlk:boss/raiden/rig2/lead
execute if entity @s[tag=rlk_mb_raiden] at 524c4b4d-5242-4100-8000-000000000000 run tp @e[type=minecraft:item_display,tag=rlk_rd_trr] ~ ~ ~ ~ ~
