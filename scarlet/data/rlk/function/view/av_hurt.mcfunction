# @s = 플레이어. 아바타가 받은 타격을 플레이어의 체력으로 (scarlet/ 팩: 원소 · 몹 레벨 없음)
execute at @e[tag=rlk_av,limit=1] positioned ~ ~1.62 ~ run function rlk:player/take_damage
