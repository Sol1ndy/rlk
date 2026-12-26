# (@s = 이 틱에 놓인 스킬 이펙트의 카드; settings/room/sk/after) billboard center · vertical 을 렌즈의 눈(북쪽 위 6.5도)을 보는 붙박이로. 아바타에 탄 카드의 자리는 등 뒤에서 본 가로 · 세로 · 앞뒤이므로
# 아바타의 등 뒤를 축으로 두고(308도) 그림만 눈 쪽으로 돌린다
tag @s add rlk_shk
execute if data entity @s {billboard:"fixed"} run return 0
execute if entity @s[tag=rlk_skf_b] run return run data merge entity @s {billboard:"fixed",Rotation:[308f,0f],transformation:{left_rotation:[0f,0.898794f,0f,0.438371f]}}
execute if data entity @s {billboard:"center"} run return run data merge entity @s {billboard:"fixed",Rotation:[180f,-6.5f]}
data merge entity @s {billboard:"fixed",Rotation:[180f,0f]}
