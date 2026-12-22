# 밀리지 않는다 (@s = 플레이어; view/kick): 마지막으로 보낸 자리로 되돌리고 속도도 0
data modify entity @e[tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
data modify entity @e[tag=rlk_av,limit=1] Pos set from storage rlk:pos body
