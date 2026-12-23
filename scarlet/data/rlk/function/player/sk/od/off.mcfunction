# 오버 드라이브가 다 됐다 (@s = 플레이어; player/sk/od/tick)
function rlk:player/sk/od/clear
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/od_off
