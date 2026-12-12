# 잠결의 별 사이드바 (@s = 플레이어; items/hook/tick_full 은 매 틱, tick_player 의 쉬는 길은 가지고 있을 때만)
execute if score #stars itv matches 1.. run scoreboard players operation 잠결의별 stacks = #stars itv
execute if score #stars itv matches 1.. run scoreboard players display name 잠결의별 stacks {text:"잠결의 별",color:"#9FE8F5"}
execute unless score #stars itv matches 1.. run scoreboard players reset 잠결의별 stacks
