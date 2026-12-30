# 끝까지 보는 클립(tail)의 이번 틱(@s = 몸): 빈틈과, 그 뒤 클립의 나머지를 보는 쉼이 부른다
scoreboard players add #ot rdm 1
execute if score #ok rdm matches 51 run function rlk:boss/raiden/p2/opn/k/p2_burst
execute if score #ok rdm matches 57 run function rlk:boss/raiden/p2/opn/k/p2_top_open
execute if score #ok rdm matches 58 run function rlk:boss/raiden/p2/opn/k/p2_side_open
execute if score #ok rdm matches 59 run function rlk:boss/raiden/p2/opn/k/p2_reel
