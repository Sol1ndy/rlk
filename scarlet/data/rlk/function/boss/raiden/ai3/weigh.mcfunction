# 무게로 고른다: 방금 쓴 것은 빼고, 방금 것이 멀리서 쏘는 것(gate · throw · rift · star · round)이면 그것들을 다 뺀다
scoreboard players set #w_pass rdm 3
scoreboard players set #w_gate rdm 3
scoreboard players set #w_empty rdm 3
scoreboard players set #w_throw rdm 2
scoreboard players set #w_rift rdm 2
scoreboard players set #w_hide rdm 3
scoreboard players set #w_star rdm 0
scoreboard players set #w_round rdm 0
execute if score #sld rdm matches 1 run scoreboard players set #w_gate rdm 2
execute if score #sld rdm matches 1 run scoreboard players set #w_empty rdm 2
execute if score #sld rdm matches 1 run scoreboard players set #w_throw rdm 1
execute if score #sld rdm matches 1 run scoreboard players set #w_star rdm 3
execute if score #sld rdm matches 1 run scoreboard players set #w_round rdm 4
execute if score #lf rdm matches 31..32 run scoreboard players set #w_pass rdm 0
execute if score #lf rdm matches 34..35 run scoreboard players set #w_gate rdm 0
execute if score #lf rdm matches 45 run scoreboard players set #w_gate rdm 0
execute if score #lf rdm matches 48..49 run scoreboard players set #w_gate rdm 0
execute if score #lf rdm matches 56 run scoreboard players set #w_gate rdm 0
execute if score #lf rdm matches 33 run scoreboard players set #w_empty rdm 0
execute if score #lf rdm matches 34..35 run scoreboard players set #w_throw rdm 0
execute if score #lf rdm matches 45 run scoreboard players set #w_throw rdm 0
execute if score #lf rdm matches 48..49 run scoreboard players set #w_throw rdm 0
execute if score #lf rdm matches 56 run scoreboard players set #w_throw rdm 0
execute if score #lf rdm matches 34..35 run scoreboard players set #w_rift rdm 0
execute if score #lf rdm matches 45 run scoreboard players set #w_rift rdm 0
execute if score #lf rdm matches 48..49 run scoreboard players set #w_rift rdm 0
execute if score #lf rdm matches 56 run scoreboard players set #w_rift rdm 0
execute if score #lf rdm matches 36 run scoreboard players set #w_hide rdm 0
execute if score #lf rdm matches 41..43 run scoreboard players set #w_hide rdm 0
execute if score #lf rdm matches 46..47 run scoreboard players set #w_hide rdm 0
execute if score #lf rdm matches 34..35 run scoreboard players set #w_star rdm 0
execute if score #lf rdm matches 45 run scoreboard players set #w_star rdm 0
execute if score #lf rdm matches 48..49 run scoreboard players set #w_star rdm 0
execute if score #lf rdm matches 56 run scoreboard players set #w_star rdm 0
execute if score #lf rdm matches 34..35 run scoreboard players set #w_round rdm 0
execute if score #lf rdm matches 45 run scoreboard players set #w_round rdm 0
execute if score #lf rdm matches 48..49 run scoreboard players set #w_round rdm 0
execute if score #lf rdm matches 56 run scoreboard players set #w_round rdm 0
scoreboard players set #sum rdm 0
scoreboard players operation #sum rdm += #w_pass rdm
scoreboard players operation #sum rdm += #w_gate rdm
scoreboard players operation #sum rdm += #w_empty rdm
scoreboard players operation #sum rdm += #w_throw rdm
scoreboard players operation #sum rdm += #w_rift rdm
scoreboard players operation #sum rdm += #w_hide rdm
scoreboard players operation #sum rdm += #w_star rdm
scoreboard players operation #sum rdm += #w_round rdm
execute store result score #r rdm run random value 0..9999
scoreboard players operation #r rdm %= #sum rdm
scoreboard players operation #r rdm -= #w_pass rdm
execute if score #r rdm matches ..-1 run return run function rlk:boss/raiden/ai3/pass
scoreboard players operation #r rdm -= #w_gate rdm
execute if score #r rdm matches ..-1 run return run function rlk:boss/raiden/ai3/gate
scoreboard players operation #r rdm -= #w_empty rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 33
scoreboard players operation #r rdm -= #w_throw rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 34
scoreboard players operation #r rdm -= #w_rift rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 35
scoreboard players operation #r rdm -= #w_hide rdm
execute if score #r rdm matches ..-1 run return run function rlk:boss/raiden/ai3/hide
scoreboard players operation #r rdm -= #w_star rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 45
scoreboard players operation #r rdm -= #w_round rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 56
