# 빈틈(@s = 라이덴의 몸): 일어나 플레이어의 오른쪽 앞으로 비켜서서 엎어진 라이덴을 지켜보고, 다음 바퀴의 앞에 제자리로 돌아와 무릎을 댄다(al_up). 그의 뒤에 그대로 있으면 라이덴 쪽으로 돌아선 카메라의 바로 앞이다
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_up
