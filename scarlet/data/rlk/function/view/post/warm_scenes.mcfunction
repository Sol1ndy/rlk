# 이야기의 장면(tools/post_fx/opening.py)과 반격 장면 · 엔딩(tools/post_fx/ending.py)의 화면 효과를 한 번씩 걸었다 뺀다 (@s = 플레이어; 검은 덮개 아래에서 부른다): 클라이언트는 효과를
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
posteffect add @s rlk:last_back
posteffect add @s rlk:last_rush
posteffect add @s rlk:last_bloom
posteffect add @s rlk:last_ask
posteffect add @s rlk:last_ink
# 장면의 렌즈(tools/post_fx/lens.py). lens_half 는 뺀다: 등장 장면이 첫 틱부터 스스로 걸고 있어, 여기서 걸었다 빼면 그 장면의 흐림이 사라진다
posteffect add @s rlk:lens_near
posteffect add @s rlk:lens_full
posteffect add @s rlk:lens_wide
posteffect add @s rlk:lens_far
posteffect add @s rlk:lens_out
# 이야기의 장면과 일심정토(tools/post_fx/opening.py). 둘은 뺀다: op_lids 는 이 검은 화면이 걷히는 틱에 걸리므로, 방금 돌았던 시계가 0 으로 돌아가지 않을 수 있다(만드느라 끊겨도
# 감긴 눈꺼풀 아래다). op_air 는 장면이 첫 틱부터 걸고 있을 수 있고, 셰이더는 play_rd 와 같은 것이다
posteffect add @s rlk:op_static
posteffect add @s rlk:op_tear
posteffect add @s rlk:op_bolt
posteffect add @s rlk:op_crack
posteffect add @s rlk:op_slow
posteffect add @s rlk:play_rd
# 새 대본의 장면들(tools/post_fx/{story_e,story_c5,story_h2}.py)
posteffect add @s rlk:e_mirror
posteffect add @s rlk:c5_time
posteffect add @s rlk:c5_sea
posteffect add @s rlk:c5_roll
posteffect add @s rlk:c5_quiet
posteffect add @s rlk:h2_tear
schedule function rlk:view/post/warm_scenes_off 3t replace
