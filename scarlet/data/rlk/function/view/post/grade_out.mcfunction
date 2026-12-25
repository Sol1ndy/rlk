# Internal: 경기장 앞길에서 돌아 나간다 (@s = 플레이어): 3초에 걸쳐 걷힌다. 다 걷힌 효과는 더 멀어지면 빠진다(view/post/grade_want 의 3)
function rlk:view/post/grade_off
posteffect add @s rlk:play_moon_out
scoreboard players set #pgS view 3
