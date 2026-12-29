# 북 5: 6째 타의 결과(@s = 몸, 타격 다음 틱). 맞춰 막았으면 북이 125 찢어진다. 너무 일찍 누른 막기(1)는 번개를 돌려보내지 못한다. 표식은 이 틱에 북이 있는 자리에 서서 카메라 쪽으로 당겨진다(drum/fore). 터뜨린 번개는 끊기(core/pat/cut) 뒤에 그린다
# 이 북은 마지막 타에서야 터진다: 그 앞에서 다 깎이면 999 에서 기다리고, 마지막 타는 놓쳤어도 터뜨린다
function rlk:boss/raiden/core/ev
scoreboard players operation #t5 rdm = #res rdm
execute if score #t5 rdm matches 2..3 at @s rotated as @s rotated ~ 0 positioned ^-0.15 ^3.97 ^-0.71 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_dr","rlk_room","rlk_mb_aux"]}
execute if score #t5 rdm matches 2..3 run function rlk:boss/raiden/drum/fore
execute if score #t5 rdm matches 2..3 run scoreboard players add #dp rdm 125
execute if score #dp rdm matches 1000.. run scoreboard players set #dp rdm 999
execute if score #t5 rdm matches 2..3 run function rlk:boss/raiden/drum/torn
execute if score #t5 rdm matches 1..3 run function rlk:boss/raiden/p/drum5/met/6
execute if score #t5 rdm matches 2..3 run function rlk:boss/raiden/p/drum5/home/6
execute if score #pat rdm matches 0 run return 1
# 퍼펙트가 아니면 갑주가 스스로 그만큼 멎는다: 다음 타는 막든 맞든 들은 박에 온다
execute unless score #t5 rdm matches 3 unless score #t5 rdm matches 5 run scoreboard players set #wt rdm 6
return fail
