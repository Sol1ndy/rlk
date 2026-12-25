# FN-cam (12-24f): 풀리기 1틱 전: 아바타의 리그가 배우와 겹쳐서 미리 보인다(자세 · 자리 · 밝기가 같아 그림은 그대로다). 다음 틱에 배우가 사라지는 순간과 리그가 나타나는
# 순간이 어긋나 한 프레임이라도 몸이 비는 일이 없게.
execute if entity @e[type=minecraft:marker,tag=rlk_mb_camp,limit=1] as @a[tag=player,tag=rlk_mb_camh,limit=1] run function rlk:mboss/cam/ready_in
