# 풀 이슬 표시 (@s = 플레이어): 숄더뷰만. 카메라 기준 왼쪽
# round Z (레인 ZC): 이슬이 없으면 옮길 것도 없다(예전: 없어도 매 틱 아바타 찾기 3번 + 표시 찾기 3번). 있으면 아바타를 한 번만 찾고 있는 칸만 옮긴다.
# 이 표시는 billboard:"center" 글자 디스플레이라 아바타에 태우지 않았다: 화면을 보는 디스플레이의 translation 은 화면 기준(위아래 각 포함)이라
# 지금의 자리(카메라가 보는 방향 기준 오른쪽 0.75칸의 세로 줄)를 translation 으로 옮기면 그림이 달라진다
execute if entity @s[tag=rlk_body] run return run kill @e[type=minecraft:text_display,tag=rlk_nfdw]
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run kill @e[type=minecraft:text_display,tag=rlk_nfdw]
execute unless score @s nfDew = @s nfDwK run function rlk:char/nefer/dw_build
execute unless score @s nfDew matches 1.. run return 0
execute at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @s rotated ~ 0 run function rlk:char/nefer/dw_tp
