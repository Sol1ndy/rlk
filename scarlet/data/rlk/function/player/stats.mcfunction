# 고정 스탯 (@s = 플레이어). scarlet/ 팩에는 레벨 · 경험치 · 장비 · 각인이 없다: 수치는 load 의 조절 지점(#st* tmp)에서 온다
#   최대 체력 #stHp · 공격력 #stAtk · 방어력 #stDef · 치명타 확률 #stCrC % · 치명타 피해 #stCrD % · 이동 속도 / 공격 속도 100 %
# 받는 피해 = 원피해 × #defK / (#defK + 방어력) × #stIn % (player/take_damage)
scoreboard players operation @s maxHealth = #stHp tmp
scoreboard players operation @s atk = #stAtk tmp
scoreboard players operation @s def = #stDef tmp
scoreboard players operation @s critChance = #stCrC tmp
scoreboard players operation @s critDamage = #stCrD tmp
scoreboard players set @s moveSpeed 100
scoreboard players set @s atkSpeed 100
# 최대 체력이 바뀌면(load 의 #stHp 를 바꾸고 /reload) 현재 체력을 같은 비율로 맞춤
execute unless score @s maxHealth = @s hpMaxPrev run function rlk:player/hp_scale
