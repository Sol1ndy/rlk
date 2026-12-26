# #v = 발을 떼는 틱이 끝날 때 #to 에 닿을 빠르기: 남은 길을 남은 틱(#left)으로 나눠 올리고, 아바타가 멀어지는 빠르기(#dv)를 더한다. #cap 까지
scoreboard players operation #v rdm = #d rdm
scoreboard players operation #v rdm -= #to rdm
scoreboard players operation #v rdm += #left rdm
scoreboard players remove #v rdm 1
scoreboard players operation #v rdm /= #left rdm
scoreboard players operation #v rdm += #dv rdm
execute if score #v rdm matches ..-1 run scoreboard players set #v rdm 0
scoreboard players operation #v rdm < #cap rdm
