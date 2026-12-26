# 옮긴다 (실행자 없음; flow/op/black/load · wait): 그 장면 · 싸움이 시작하는 자리
scoreboard players set #opP fl 3
scoreboard players set #opT fl 0
# 난이도를 고른 채팅창을 연 채로 두면 포인터가 그 글 위에 남아 그 설명(settings/lv_say 의 hover_event)이 장면 a 위에 떠 있다: 빈 줄 셋으로 글을 포인터에서 밀어 올린다
execute if score #opK fl matches 1 run tellraw @a[tag=player] {text:" \n \n "}
execute if score #opK fl matches 1 as @a[tag=player,limit=1] run return run function rlk:flow/go {x:280.5,y:201,z:454.5,yaw:0,pitch:0}
execute if score #opK fl matches 2 as @a[tag=player,limit=1] run return run function rlk:flow/go {x:901.5,y:201,z:602.5,yaw:176.5,pitch:0}
execute if score #opK fl matches 3 as @a[tag=player,limit=1] run return run function rlk:flow/go {x:280.5,y:201,z:463.5,yaw:180,pitch:0}
execute if score #opK fl matches 4 as @a[tag=player,limit=1] run return run function rlk:flow/go {x:890.5,y:201,z:114.01,yaw:180,pitch:0}
execute as @a[tag=player,limit=1] run function rlk:flow/go {x:889.7,y:201,z:112.5,yaw:177,pitch:0}
