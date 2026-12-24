# 피격 대상에 데미지 표시 + 타격 이펙트 후 체력 차감 (@s = 몹, at @s)
# 입력: #dmg = 데미지, #crit = 치명타(0/1), #stunHit = 경직 여부(0/1), #skillDmg = 스킬 데미지 여부(0/1), #trueDmg = 진짜 피해(0/1)
#       ※ 호출 전에 combat/clear_atkflags 로 초기화한 뒤 필요한 값만 설정할 것
# 출력: #hitLanded, #mobKilled(처치 수 누적), #killBoss(boss 태그 처치)
# scarlet/ 팩: 모든 피해는 물리(원소 부착 · 반응 · 저항 · 레벨 보정 없음). 처치해도 경험치 · 골드 · 회복 구슬 · 아이템이 없다
# 중간보스: 쓰러지는 중에는 아무 피해도 받지 않음, 무적(rlk_mb_inv: 등장 · 모듈의 무적 동작)은 진짜 피해(#trueDmg)만 받음
execute if entity @s[tag=rlk_mb_dying] run return 0
execute if entity @s[tag=rlk_mb_inv] unless score #trueDmg tmp matches 1 run return 0
# 낙월 사선(패턴 17)으로 떠 있는 동안(발 높이 2.2칸)의 기본 공격: 1 · 2타는 그녀 밑으로 들어간 3칸 안에서만, 3타(한 바퀴, 방향 마커 없음)는 닿지 않는다. 4타와 스킬은 제 거리대로
execute if score #basic tmp matches 1 if entity @s[tag=rlk_mb_scarlet] if score #pat hr matches 17 if score #pt hr matches 8..41 unless entity @e[tag=rlk_melee_origin,distance=..3] unless entity @a[scores={atkStep=3}] run return 0
scoreboard players set #hitLanded tmp 1
# 중간보스 몸체: 이번 타격을 모듈에 알림(점수만 바꿈, 재귀 금지)
execute if entity @s[tag=rlk_mb_body] unless score #trueDmg tmp matches 1 run function rlk:mboss/d/on_hit
# 피해 보정(균형치 · 보스별 받는 피해). 진짜 피해는 건너뜀
execute unless score #trueDmg tmp matches 1 run function rlk:combat/apply_mods
# 대미지 숫자 색(물리)
function rlk:combat/color
execute store result storage rlk:combat dmg int 1 run scoreboard players get #dmg tmp
# 겹침 방지용 랜덤 스폰 오프셋
execute store result storage rlk:combat ox float 0.1 run random value -8..8
execute store result storage rlk:combat oz float 0.1 run random value -8..8
execute store result storage rlk:combat oy float 0.1 run random value 16..26
execute unless entity @s[tag=rlk_mb_scarlet] if score #crit tmp matches 1 run function rlk:combat/text_crit_macro with storage rlk:combat
execute unless entity @s[tag=rlk_mb_scarlet] if score #crit tmp matches 0 run function rlk:combat/text_normal_macro with storage rlk:combat
# round W (통합, 리뷰 T3-09): 홍련의 몸체에 뜨는 숫자는 작게, 그녀 옆에서(combat/text_normal_side) — 예비 동작 · 칼의 궤적을 가리지 않게
execute if entity @s[tag=rlk_mb_scarlet] run function rlk:combat/text_normal_side

# 타격 임팩트 (진짜 피해는 컷신의 체력 단계다 — 칼자루 · 메치기 · 발차기에 칼을 휘두른 호가 뜨지 않게 한다)
# (엔딩 직전 장면의 마지막 틱이 하는 처치는 칼이 닿는 순간이 아니라 화면이 바뀌는 순간이다: 불꽃을 내지 않는다. #sq_keep hr 1 = 그 틱)
execute unless score #sq_keep hr matches 1 run particle minecraft:crit ~ ~1 ~ 0.25 0.35 0.25 0.12 12
execute unless score #trueDmg tmp matches 1 run particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1
execute if score #crit tmp matches 1 run particle minecraft:enchanted_hit ~ ~1 ~ 0.4 0.5 0.4 0.25 20
# 기본공격 경직
execute if score #stunHit tmp matches 1 run function rlk:mob/stun
# 기본 공격: 경직을 조금 길게 + 살짝 밀어냄
execute if score #basic tmp matches 1 if score #dmg tmp matches 1.. run function rlk:mob/basic_hit
# 타격감: 빨간 피격 번쩍임 (i-frame 리셋 후 damage 0) — 실제 데미지(체력 감소)가 있을 때만
execute if score #dmg tmp matches 1.. run data merge entity @s {InvulnerableTime:0s,HurtTime:0s}
execute if score #dmg tmp matches 1.. unless entity @e[tag=rlk_av,limit=1] run damage @s 0 minecraft:generic
execute if score #dmg tmp matches 1.. if entity @e[tag=rlk_av,limit=1] run damage @s 0 minecraft:generic by @e[tag=rlk_av,limit=1]

# 체력 차감 (몹의 체력은 스코어 mhpC — 바닐라 체력 1024 제한 없음)
execute unless score @s mhpM matches 1.. run function rlk:mob/hp_init
scoreboard players operation #mobHP tmp = @s mhpC
scoreboard players operation #mobHP tmp -= #dmg tmp
execute if score #mobHP tmp matches ..0 run scoreboard players add #mobKilled tmp 1
execute if score #mobHP tmp matches ..0 if entity @s[tag=boss] run scoreboard players set #killBoss tmp 1
# 중간보스: 몸체는 쓰러지는 연출 뒤에 사라짐
execute if score #mobHP tmp matches ..0 if entity @s[tag=rlk_mb_body] run function rlk:mboss/death_start
execute if score #mobHP tmp matches ..0 unless entity @s[tag=rlk_mb_body] run kill @s
execute if score #mobHP tmp matches 1.. run scoreboard players operation @s mhpC = #mobHP tmp
# 베타 스킬에 맞은 작은 적: 치던 것을 끊고 밀려나거나 넘어진다(홍련의 반응은 모듈이 한다: 위의 mboss/d/on_hit)
execute if score #skillDmg tmp matches 1 if score #mobHP tmp matches 1.. unless entity @s[tag=boss] run function rlk:mob/sk_react
