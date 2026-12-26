# #d = 몸에서 아바타까지 바닥에서 잰 거리 (1/100칸; @s = 몸). 앞 틱의 거리에서 제 걸음을 뺀 것(#dpr)에서 시작하므로 뉴턴의 방법 한 번이면 된다(걷고 달리는 아바타에게 0.02칸 안쪽)
# #dv = 아바타가 앞 틱부터 멀어진 거리(0.4칸까지). 이어 재지 않았으면 0
execute if score #dc rdm = #clk rdm run return 0
execute store result score #dx rdm run data get entity @e[tag=rlk_body,limit=1] Pos[0] 100
execute store result score #t rdm run data get entity @s Pos[0] 100
scoreboard players operation #dx rdm -= #t rdm
scoreboard players operation #dx rdm *= #dx rdm
execute store result score #dz rdm run data get entity @e[tag=rlk_body,limit=1] Pos[2] 100
execute store result score #t rdm run data get entity @s Pos[2] 100
scoreboard players operation #dz rdm -= #t rdm
scoreboard players operation #dz rdm *= #dz rdm
scoreboard players operation #dx rdm += #dz rdm
scoreboard players add #dc rdm 1
execute unless score #dc rdm = #clk rdm run function rlk:boss/raiden/core/dist0
execute if score #dpr rdm matches ..0 run scoreboard players set #dpr rdm 1
scoreboard players operation #d rdm = #dx rdm
scoreboard players operation #d rdm /= #dpr rdm
scoreboard players operation #d rdm += #dpr rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #dv rdm = #d rdm
scoreboard players operation #dv rdm -= #dpr rdm
execute if score #dv rdm matches 41.. run scoreboard players set #dv rdm 40
scoreboard players operation #dpr rdm = #d rdm
