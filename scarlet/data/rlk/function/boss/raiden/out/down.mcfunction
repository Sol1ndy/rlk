# 더는 맞지 않는다(@s = 몸): 힘이 풀려 내려앉는다
tag @s add rlk_mb_inv
scoreboard players set #stg rdm 32
scoreboard players set #ok rdm 57
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig2/play/p2_reel
execute at @s run function rlk:boss/raiden/fx/snd/p2/reel
execute at @s positioned ~ 200.35 ~ run function rlk:mboss/mv/glide {t:12}
