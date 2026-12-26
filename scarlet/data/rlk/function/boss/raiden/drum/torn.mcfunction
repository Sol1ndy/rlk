# 깎인 양(#dp)만큼 찢어져 보인다(@s = 몸): 250 마다 한 줄, 다 깎이면 터진다
execute if score #dst rdm matches 5 run return 0
execute if score #dp rdm matches 1000.. run return run function rlk:boss/raiden/drum/burst
scoreboard players set #t rdm 0
execute if score #dp rdm matches 1.. run scoreboard players set #t rdm 1
execute if score #dp rdm matches 251.. run scoreboard players set #t rdm 2
execute if score #dp rdm matches 501.. run scoreboard players set #t rdm 3
execute if score #dp rdm matches 751.. run scoreboard players set #t rdm 4
execute unless score #t rdm = #dst rdm run function rlk:boss/raiden/drum/tear
