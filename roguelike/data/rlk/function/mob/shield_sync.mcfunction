# @s = 이 몹의 클릭 실드(msid 가 같음), 자리 = 몹 (mob/shield_ensure). 자리가 이미 같으면 tp 를 생략한다(결과는 같고 패킷 · 명령이 없다)
scoreboard players set #hasSh tmp 1
execute unless entity @s[distance=0] run tp @s ~ ~ ~
tag @s add rlk_msync
