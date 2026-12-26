# 살아남은 북의 앞에 올 사이 패턴을 무게로 고른다: 방금 쓴 것(#lf)은 뺀다
scoreboard players set #w_cuts rdm 3
scoreboard players set #w_blinks rdm 3
scoreboard players set #w_clap rdm 3
scoreboard players set #w_spears rdm 2
scoreboard players set #w_rings rdm 2
execute if score #lf rdm matches 16 run scoreboard players set #w_cuts rdm 0
execute if score #lf rdm matches 17 run scoreboard players set #w_blinks rdm 0
execute if score #lf rdm matches 20 run scoreboard players set #w_clap rdm 0
execute if score #lf rdm matches 18 run scoreboard players set #w_spears rdm 0
execute if score #lf rdm matches 21 run scoreboard players set #w_rings rdm 0
scoreboard players set #sum rdm 0
scoreboard players operation #sum rdm += #w_cuts rdm
scoreboard players operation #sum rdm += #w_blinks rdm
scoreboard players operation #sum rdm += #w_clap rdm
scoreboard players operation #sum rdm += #w_spears rdm
scoreboard players operation #sum rdm += #w_rings rdm
execute store result score #r rdm run random value 0..9999
scoreboard players operation #r rdm %= #sum rdm
scoreboard players operation #r rdm -= #w_cuts rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 16
scoreboard players operation #r rdm -= #w_blinks rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 17
scoreboard players operation #r rdm -= #w_clap rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 20
scoreboard players operation #r rdm -= #w_spears rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 18
scoreboard players operation #r rdm -= #w_rings rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 21
