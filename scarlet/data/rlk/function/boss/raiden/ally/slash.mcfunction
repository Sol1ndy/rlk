# 베는 틱(@s = 표식)
execute if score #gone rdm matches 0 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] positioned ~ ~1.3 ~ run function rlk:boss/raiden/fx/p3/ally_cut
execute if score #gone rdm matches 0 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] positioned ~ ~1.3 ~ run function rlk:boss/raiden/fx/snd/p3/ally_cut
function rlk:boss/raiden/ally/hurt
