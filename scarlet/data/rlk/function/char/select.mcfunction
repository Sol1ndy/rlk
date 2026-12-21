# 캐릭터 다시 고르기 (@s = 플레이어): scarlet/ 팩에는 루미네뿐이다. 상태를 지우고 무기 · 아바타 스킨을 다시 만든다
data modify storage rlk:chars cur set value {id:"lumine"}
function rlk:char/load_cur with storage rlk:chars cur
function rlk:char/player_init
clear @s *[minecraft:custom_data~{rlk_ui:{}}]
execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/reskin with storage rlk:chars cur.info
