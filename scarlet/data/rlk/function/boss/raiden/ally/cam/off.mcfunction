# 싸움을 떠나는 길마다: 다시 3.5칸(부르는 이 없음, 여러 번 불러도 된다). 장면이 카메라를 갖고 있으면 적어만 둔다: 장면이 돌려줄 때 읽는다
execute if score #cam rdm matches ..350 run return run scoreboard players set #cam rdm 0
execute if score #cam rdm matches 1.. run data modify storage rlk:view ride.d set value 3.5d
execute if score #cam rdm matches 1.. unless entity @a[tag=rlk_mb_camh] unless score #ph rdm matches 9 run function rlk:view/ride_apply
scoreboard players set #cam rdm 0
