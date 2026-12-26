# /reload 뒤(@s = 몸): 숙인 채로 이어 간다. 갑주가 떠난 뒤면 맨몸으로 무릎을 꿇는 데부터
execute if score #at rdm matches 63.. run scoreboard players set #at rdm 62
execute if score #at rdm matches 62 run return run function rlk:boss/raiden/out/body
function rlk:boss/raiden/p2/look
function rlk:boss/raiden/rig2/play/p2_reel
