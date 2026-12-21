# 시험: /function rlk:flow/test/boss — 홍련전을 흐름의 길로 바로 시작(test/arena 다음 입구를 넘은 것과 같음: flow/arena/enter)
function rlk:flow/test/arena
execute if score #flSt fl matches 5 as @a[tag=player,limit=1] run function rlk:flow/arena/enter
