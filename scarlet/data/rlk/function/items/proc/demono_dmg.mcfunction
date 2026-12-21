# @s = 플레이어. 데모노미콘 피해 계산(공격력의 #demonoCoef%, 강화 단계로 조정). 원소는 호출한 마법이 정함(불기둥 = 불, 촉수 = 물, 서리 화살 = 얼음)
scoreboard players operation #dmg tmp = @s atk
scoreboard players operation #dmg tmp *= #demonoCoef tmp
scoreboard players operation #dmg tmp /= #100 tmp
scoreboard players set #crit tmp 0
scoreboard players set #stunHit tmp 0
function rlk:combat/clear_atkflags
scoreboard players set #elU tmp 1000
# 아이템 효과로 주는 피해(각인 협동이 올려 주고 해류 · 금강은 빼는 기준). 마법을 쏜 함수가 끝에서 내린다
scoreboard players set #sub itv 1
