# 바람을 끊는다: 소리 하나가 길어서 부르지 않는 것만으로는 멎지 않는다
execute unless score #wnd rdm matches 1.. run return 0
scoreboard players set #wnd rdm 0
stopsound @a[tag=player] hostile minecraft:item.elytra.flying
