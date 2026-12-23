# 아이템 하나를 옮긴다 (@s = 플레이어; macro s = 원래 칸, d = 옮길 빈칸; player/hotbar/move)
$item replace entity @s $(d) from entity @s $(s)
$item replace entity @s $(s) with air
