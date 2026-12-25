# 컷신이 건너뛸 수 있는 동안 틱마다 한 번 부른다(누가 불러도 된다). 표시를 켜고 점프 키(스페이스바)를 본다.
# 20틱을 누르고 있어 원이 다 찬 틱에만 1, 그 밖에는 0 을 돌려준다. 표시가 켜진 뒤 키가 한 번 떨어진 것을 보고 나서야 센다
scoreboard players set #spL sk 1
scoreboard players add #spT sk 1
# 다 찬 뒤의 번쩍임은 끝까지 둔다(마지막 결투를 건너뛰면 바로 엔딩이 이어서 부른다)
execute if score #spS sk matches 5 if score #spT sk matches ..5 run return 0
execute unless score #spS sk matches 1..4 run function rlk:view/skip/on
scoreboard players set #spK sk 0
execute as @a[tag=player,limit=1] if predicate rlk:in_jump run scoreboard players set #spK sk 1
execute if score #spK sk matches 0 run scoreboard players set #spA sk 1
# 누른 채로 들어온 키는 떨어질 때까지 누르지 않은 것으로 본다
execute if score #spA sk matches 0 run scoreboard players set #spK sk 0
# 누르는 중
execute if score #spS sk matches 3 if score #spK sk matches 1 run return run function rlk:view/skip/fill
execute if score #spS sk matches 3 run function rlk:view/skip/back
# 나타나는 중에 누르면 바로 센다. 원이 되돌아가는 중이면 다 돌아간 뒤부터 센다
execute if score #spS sk matches 1 if score #spT sk matches ..5 if score #spK sk matches 0 run return 0
execute if score #spS sk matches 4 if score #spT sk matches ..3 run return 0
execute unless score #spS sk matches 2 run function rlk:view/skip/idle
execute if score #spK sk matches 1 run function rlk:view/skip/press
return 0
