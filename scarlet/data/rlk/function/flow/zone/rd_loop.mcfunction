# (flow/zone/ready) 남은 몹 자리 rlk:flow mq 를 하나씩: 안 읽힌 청크가 있으면 #ok fl 0
execute unless data storage rlk:flow mq[0] run return 0
function rlk:flow/zone/rd_one with storage rlk:flow mq[0]
data remove storage rlk:flow mq[0]
function rlk:flow/zone/rd_loop
