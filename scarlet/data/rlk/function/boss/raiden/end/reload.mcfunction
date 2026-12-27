# /reload 뒤(@s = 몸): 무릎을 꿇는 데부터. 화면이 벌써 어두워지고 있으면 시계는 그대로 간다: 검은 화면이 다시 처음부터 덮이지 않게
execute unless score #at rdm matches 50.. run scoreboard players set #at rdm 0
function rlk:boss/raiden/rig/init
execute at @s run function rlk:boss/raiden/end/body
