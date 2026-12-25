# Internal: 경기장 앞길로 들어섰다 (@s = 플레이어): 3초에 걸쳐 달밤의 색이 된다. 다 된 뒤에도 play_moon 과 같은 그림이라 그대로 두고, 다음에 다시 걸 때 바뀐다
function rlk:view/post/grade_off
posteffect add @s rlk:play_moon_in
scoreboard players set #pgS view 1
