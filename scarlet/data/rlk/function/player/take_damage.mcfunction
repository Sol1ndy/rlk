# 피격 (@s = 플레이어, at @s anchored eyes). 입력: #dmgIn = 원피해, 피해 문맥 #hcK · #hcC · #hcNP · #hcND · 태그 rlk_hc_atk(player/def/judge)
# 실제 피해 = 원피해 × #defK / (#defK + 방어력) × #stIn %. scarlet/ 팩: 고정 방어 상수(load 의 #defK), 원소 · 몹 레벨 · 보호막 · 아이템 보정 없음
# round D (레인 DS): 사망 연출 중에는 맞지 않는다(판정 · 피해 없음; 피해 문맥만 지움)
execute if score @s dthP matches 1.. run return run function rlk:player/death/hit_void
scoreboard players set #dodged tmp 0
# 패링할 수 없는 큰 공격인가(판정이 피해 문맥을 지우기 전에; view/post/hit 이 읽는다)
scoreboard players operation #hbN tmp = #hcNP tmp
# 무적 · 닷지 · 패링 판정(전투 개편 C). #dodged 1 = 피해 없음, #parT 1~2 = 패링으로 줄인 피해
function rlk:player/def/judge
execute if score #dodged tmp matches 1 run return 0
scoreboard players operation #dfK tmp = #defK tmp
scoreboard players operation #dfD tmp = #dfK tmp
scoreboard players operation #dfD tmp += @s def
scoreboard players operation #dmgIn tmp *= #dfK tmp
scoreboard players operation #dmgIn tmp /= #dfD tmp
scoreboard players operation #dmgIn tmp *= #stIn tmp
scoreboard players operation #dmgIn tmp /= #100 tmp
execute if score #dmgIn tmp matches ..0 run scoreboard players set #dmgIn tmp 1
scoreboard players set #elem tmp 0
# 2단계 · 1단계 패링: 피해를 줄임
execute if score #parT tmp matches 1..2 run function rlk:player/def/par_keep
# (받는 피해 감소 등 피격 보정은 여기에 추가)
# 베타 스킬의 슈퍼아머: 받는 피해 #saDmg %. 슈퍼아머를 깨는 타격(#hitStr sk 2)은 그대로
execute if score #sa sk matches 1 unless score #hitStr sk matches 2 run function rlk:player/sk/soak
scoreboard players operation @s curHealth -= #dmgIn tmp
execute if score @s curHealth matches ..0 run scoreboard players set @s curHealth 0
scoreboard players operation #hurtDmg tmp = #dmgIn tmp
execute if score #hurtDmg tmp matches 1.. run function rlk:player/hurt_do
# 아바타: 붉은 번쩍임과(아무 행동도 하지 않는 중이면) 움찔. 1 · 2단계로 막은 타격에는 없다(칼이 밀리는 동작 guard_hit)
execute if score #hurtDmg tmp matches 1.. unless score #parT tmp matches 1..2 run function rlk:char/motion/hurt
# 화면: 붉은 가장자리와 짧은 흔들림
execute if score #hurtDmg tmp matches 1.. unless score #parT tmp matches 1..2 run function rlk:view/post/hit
# (피격 시 발동 효과는 여기에 추가)
