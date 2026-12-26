# #d = 몸에서 아바타까지 바닥에서 잰 거리 (1/100칸, 1 이상; @s = 몸). 앞 틱에 잰 값에서 이어 셈하므로 뉴턴의 방법 두 번이면 된다
# #dv = 아바타가 앞 틱부터 멀어진 거리(라이덴의 걸음은 뺀 것). 이어 재지 않았으면 0
execute if score #dc rdm = #clk rdm run return 0
execute store result score #dx rdm run data get entity @e[tag=rlk_body,limit=1] Pos[0] 100
execute store result score #t rdm run data get entity @s Pos[0] 100
scoreboard players operation #dx rdm -= #t rdm
execute store result score #dz rdm run data get entity @e[tag=rlk_body,limit=1] Pos[2] 100
execute store result score #t rdm run data get entity @s Pos[2] 100
scoreboard players operation #dz rdm -= #t rdm
scoreboard players operation #t2 rdm = #dx rdm
scoreboard players operation #t2 rdm *= #dx rdm
scoreboard players operation #t rdm = #dz rdm
scoreboard players operation #t rdm *= #dz rdm
scoreboard players operation #t2 rdm += #t rdm
scoreboard players operation #t rdm = #clk rdm
scoreboard players operation #t rdm -= #dc rdm
scoreboard players operation #dc rdm = #clk rdm
scoreboard players operation #t3 rdm = #t rdm
execute unless score #t3 rdm matches 1 run function rlk:boss/raiden/core/dist0
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
execute if score #d rdm matches ..0 run scoreboard players set #d rdm 1
scoreboard players operation #dv rdm = #d rdm
scoreboard players operation #dv rdm -= #dp rdm
scoreboard players operation #dp rdm = #d rdm
execute unless score #t3 rdm matches 1 run scoreboard players set #dv rdm 0
execute if score #dv rdm matches 41.. run scoreboard players set #dv rdm 40
execute if score #dv rdm matches ..-41 run scoreboard players set #dv rdm -40
