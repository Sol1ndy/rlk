# 클리어(#flCl fl 1: flow/on_clear)가 뜰 차례를 기다림: 플레이어의 큰 제목 줄이 비면(엔딩의 검은 화면이 걷히면) flow/clear/show
execute as @a[tag=player,limit=1] unless score @s vBig matches 1.. at @s run function rlk:flow/clear/show
