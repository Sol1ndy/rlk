# 캐릭터 다시 고르기 (@s = 플레이어): scarlet/ 팩에는 루미네뿐이다. 상태를 지우고 무기를 다시 만든다(아바타 리그는 char/motion/tick 이 다시 세운다)
data modify storage rlk:chars cur set value {id:"lumine"}
function rlk:char/load_cur with storage rlk:chars cur
function rlk:char/player_init
clear @s *[minecraft:custom_data~{rlk_ui:{}}]
