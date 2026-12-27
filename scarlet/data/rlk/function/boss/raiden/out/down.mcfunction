# 갑주를 입은 채 쓰러진다(@s = 몸, death_start): 힘이 풀려 내려앉는다
scoreboard players set #stg rdm 32
scoreboard players set #ok rdm 57
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig2/play/p2_reel
execute at @s run function rlk:boss/raiden/fx/snd/p2/reel
execute at @s positioned ~ 200.35 ~ run function rlk:mboss/mv/glide {t:12}
