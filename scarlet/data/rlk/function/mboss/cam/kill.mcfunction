# FN-cam: the cameras and their texts gone (a module's sequence end / cancel / cleanup), the stored line and hint blank
# (new cameras start without a text). A player still spectating one falls back to their own view by the game itself;
# rlk:tick's release (the request has stopped) puts them back. #mbCamS mb 0 (12-24e): 일부러 지웠다. 장면이 틱 사이에 취소되면 플레이어는 다음 틱의
# 끝에야 풀리는데, 그 틱의 mboss/cam/av 가 카메라를 다시 만들면 지울 사람이 없는 카메라가 남는다
kill @e[tag=rlk_mb_camx]
scoreboard players set #mbCamS mb 0
data modify storage rlk:mboss camtx set value {line:{text:"",background:0},hint:{text:"",background:0}}
