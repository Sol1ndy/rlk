# 먼 자리로 옮긴 틱 (@s = 플레이어; view/sync): 아바타에 타고 있던 것들(플레이어의 받침 · 보이는 몸)을 새 자리에서 새로 만든다.
# 서버는 탄 것의 자리를 클라이언트에 보내지 않고, 클라이언트는 제가 가진 청크 안에 있는 것만 움직인다. 새 자리의 청크가 서버에서는 읽혔지만 빛을 아직 셈하느라
# 클라이언트에 가지 않은 틱에 옮기면 탄 것들은 클라이언트에서 옛 자리에 남는다: 몸이 보이지 않고 키도 듣지 않은 채로, 나갔다 들어올 때까지 낫지 않았다.
# 받침이 없는 때(컷신의 카메라 · 사망 공간)와 몸이 없는 때는 그대로 둔다: 저마다 돌아올 때 새로 만든다
execute if entity @e[tag=rlk_vseat,limit=1] at @e[tag=rlk_av,limit=1] run function rlk:view/far_seat
execute if entity 524c4b50-4d52-4947-8000-000000000001 run function rlk:char/motion/spawn
