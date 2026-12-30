# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 보라 별: 막을 수 없는 타의 예고. 부른 자리(앞손 옆의 자루, 높이 1.3칸)에 그대로 뜬다(그림은 모든 보스가 쓰는 예고의 별과 같다. 고리의 반지름이 1.2칸이 되게 조금 줄인다: 물에 덜 잘린다)
function rlk:player/def/fx/g/size
scoreboard players set #rdfN tmp 80
scoreboard players operation #s cb *= #rdfN tmp
scoreboard players set #rdfN tmp 100
scoreboard players operation #s cb /= #rdfN tmp
scoreboard players set #btCue cb 2
kill @e[type=minecraft:text_display,tag=rlk_cb_air]
function rlk:player/def/fx/g/tell_v1
