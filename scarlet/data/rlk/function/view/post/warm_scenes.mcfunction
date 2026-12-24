# 반격 장면과 엔딩의 화면 효과(tools/post_fx/ending.py)를 한 번씩 걸었다 뺀다 (@s = 플레이어; 등장 장면의 검은 덮개 아래에서 부른다): 클라이언트는 효과를
# 처음 그리는 순간에 셰이더를 만드느라 잠깐 끊긴다. 칼이 부딪히는 바로 그 틱에 끊기지 않게 미리 만든다
posteffect add @s rlk:clash
posteffect add @s rlk:clash_open
posteffect add @s rlk:clash_arc
posteffect add @s rlk:clash_max
posteffect add @s rlk:clash_a
posteffect add @s rlk:clash_b
posteffect add @s rlk:clash_c
posteffect add @s rlk:clash_star
posteffect add @s rlk:clash_lock
posteffect add @s rlk:clash_hilt
posteffect add @s rlk:clash_kick
posteffect add @s rlk:clash_air1
posteffect add @s rlk:clash_air2
posteffect add @s rlk:clash_air3
posteffect add @s rlk:clash_air4
posteffect add @s rlk:air_sky
posteffect add @s rlk:air_sky2
posteffect add @s rlk:air_moon
posteffect add @s rlk:tilt_lock
posteffect add @s rlk:tilt_open
posteffect add @s rlk:tilt_back
posteffect add @s rlk:tilt_l
posteffect add @s rlk:tilt_r
posteffect add @s rlk:talk_soft1
posteffect add @s rlk:talk_soft2
posteffect add @s rlk:talk_soft3
posteffect add @s rlk:talk_soft4
posteffect add @s rlk:talk_soft5
posteffect add @s rlk:talk_wide
posteffect add @s rlk:fade_star
schedule function rlk:view/post/warm_scenes_off 3t replace
