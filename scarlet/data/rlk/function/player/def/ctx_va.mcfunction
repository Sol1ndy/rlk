# 피해 문맥 (@s = 바닐라 피해를 준 엔티티(on attacker: 투사체면 쏜 것); view/av_tick · player/hurt_ctx). 등급: boss
# 태그면 보스(2), 그 밖 0. 종류 1(근접, 바닐라는 구분하지 않음). 패링 · 닷지 모두 됨
tag @s add rlk_hc_atk
scoreboard players set #hcK tmp 1
execute if entity @s[tag=boss] run scoreboard players set #hcC tmp 2
