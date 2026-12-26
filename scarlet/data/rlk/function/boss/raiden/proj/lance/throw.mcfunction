# @s = 떠 있던 창(그 자리와 방향): 금빛 별이 뜨고, 이 틱의 가슴을 향해 떠난다. 이 틱부터 날아간다
execute positioned ^ ^ ^0.9 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/snd/parry_cue
function rlk:boss/raiden/fx/snd/lance
execute positioned ~ ~-1.25 ~ facing entity @e[tag=rlk_body,limit=1] feet positioned as @s run tp @s ~ ~ ~ ~ ~
scoreboard players set @s rdm 14
tag @s add rlk_rd_pf
