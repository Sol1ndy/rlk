# 스킨을 바꾸었거나 처음부터 다시 할 때 (@s = 플레이어; settings/skin/set · player/reset_one): 상태를 지우고 무기를 다시 만든다(아바타 리그는 char/motion/tick 이 다시 세운다)
function rlk:char/load_cur
function rlk:char/player_init
clear @s *[minecraft:custom_data~{rlk_ui:{}}]
