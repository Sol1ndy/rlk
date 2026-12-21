# 불씨의 맹약 사이드바: 전의 (@s = 플레이어; items/hook/tick_full 은 매 틱, tick_player 의 쉬는 길은 가지고 있을 때만)
execute if score #oath itv matches 1.. run scoreboard players operation 전의 stacks = #oath itv
execute if score #oath itv matches 1.. run scoreboard players display name 전의 stacks {text:"전의",color:"#FF6B4A"}
execute unless score #oath itv matches 1.. run scoreboard players reset 전의 stacks
