# FN-cam (12-24f): 화면 그대로 풀리는 길 1 (@s = 플레이어, 아직 관전 중; 실행 자리 = 아바타의 발밑): 받침을 처음부터 앉을 자리에, 크기와 카메라 거리를 지닌 채로 만든다. 예전처럼 발밑에
# 만들어 태우면 첫 틱의 시점이 1.8칸 낮다.
kill @e[tag=rlk_vseat]
tp @e[type=minecraft:mannequin,tag=rlk_av,limit=1] ~ ~ ~
function rlk:view/ride_apply
function rlk:mboss/cam/play_sit with storage rlk:view rv
ride @e[tag=rlk_vseat,limit=1] mount @e[type=minecraft:mannequin,tag=rlk_av,limit=1]
