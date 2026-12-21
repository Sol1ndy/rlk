# Try again in 10 t (sp/retry). #spWait 1 = a start is pending (mboss/cleanup clears it: the retry then does nothing).
scoreboard players set #spWait mb 1
title @a[tag=player] actionbar {text:"경기장을 준비하는 중입니다",color:"gray"}
schedule function rlk:mboss/sp/retry 10t replace
