# 열린 가슴에 들어갔다: 한 번 열릴 때의 첫 타만 균형 1칸을 깎는다. 두 번이 넘으면 다음 타가 세진다
scoreboard players add #bh rdm 1
execute if score #bh rdm matches 1 run scoreboard players set #bp rdm 1
