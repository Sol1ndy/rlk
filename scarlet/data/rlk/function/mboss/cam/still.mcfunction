# FN-cam (12-24f): 풀리기 5틱 전 (실행 자리와 방향 = 배우의 발밑; {s}: 0 = 칼을 든 채, 1 = 칼을 등에 멘 채): 숨어 있는 아바타가 배우의 자리로 간다.
$execute as @a[tag=player,tag=rlk_mb_camh,limit=1] run function rlk:mboss/cam/still_in {s:$(s)}
