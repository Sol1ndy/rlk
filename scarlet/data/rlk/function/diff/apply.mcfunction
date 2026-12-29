# 난이도에서 나오는 수를 모두 만드는 한 곳 (실행자 없음; load · diff/set). 난이도 #lv opt: 0 쉬움 · 1 보통 · 2 어려움 · 3 극한 · 4 간고등어. 월드에 남고, 아직 없으면 보통
execute unless score #lv opt matches 0..4 run scoreboard players set #lv opt 1

# ===== 보통의 값(조절 지점) =====
# 받는 피해(%): 방어 뒤에 곱한다(player/take_damage) · 주는 피해(%): 그로기 보너스 뒤에 곱한다(combat/apply_mods)
scoreboard players set #stIn tmp 228
scoreboard players set #stOut tmp 100
# 패링 창(F 를 받은 틱 = 0): #parW3 틱 미만 = 3단계(퍼펙트), #parW2 미만 = 2단계, #parW1 미만 = 1단계, 그 뒤 = 실패
scoreboard players set #parW3 tmp 4
scoreboard players set #parW2 tmp 7
scoreboard players set #parW1 tmp 11
# 패링의 쿨타임(틱): 아무것도 막지 못한 F 뒤 이만큼은 다음 F 를 받지 않는다(player/def/press). 막으면 바로 다시 받는다. 사용자 12-29: 「몹의 공격사이 최소간격 >= 패링 쿨타임이 되도록」
# 보스의 막을 수 있는 두 타는 어느 난이도에서나 이만큼은 떨어져 있다(tools/dev/sim/rai/test_gap.py 가 두 보스의 모든 패턴에서 잰다)
scoreboard players set #parGap tmp 8
# 닷지 창(누른 틱 = 0): #dgPW 틱 미만에 맞을 공격 = 퍼펙트 닷지(모든 적), #dgLW 틱 미만 = 일반 몹 · 정예(#dgLooseC: load)만 회피
scoreboard players set #dgPW tmp 4
scoreboard players set #dgLW tmp 8
# 보스의 공격 패턴이 모듈의 표에 적힌 틱보다 이만큼(%) 빠르다(mboss/quick). 사용자 12-26: 「보통 난이도의 패턴속도도 +10% 해」
scoreboard players set #qk opt 10

# ===== 난이도의 차이(보통 = 100 %) =====
# 받는 피해: 160 · 228 · 274 · 296 · 114 % / 주는 피해: 130 · 100 · 100 · 100 · 150 % (번호 순서, 반올림)
scoreboard players set #lvIn opt 100
execute if score #lv opt matches 0 run scoreboard players set #lvIn opt 70
execute if score #lv opt matches 2 run scoreboard players set #lvIn opt 120
execute if score #lv opt matches 3 run scoreboard players set #lvIn opt 130
execute if score #lv opt matches 4 run scoreboard players set #lvIn opt 50
scoreboard players operation #stIn tmp *= #lvIn opt
scoreboard players add #stIn tmp 50
scoreboard players operation #stIn tmp /= #100 tmp
scoreboard players set #lvOut opt 100
execute if score #lv opt matches 0 run scoreboard players set #lvOut opt 130
execute if score #lv opt matches 4 run scoreboard players set #lvOut opt 150
scoreboard players operation #stOut tmp *= #lvOut opt
scoreboard players add #stOut tmp 50
scoreboard players operation #stOut tmp /= #100 tmp
# 어려움 · 극한: 창이 모두 1틱씩 좁다
execute if score #lv opt matches 2..3 run scoreboard players remove #parW3 tmp 1
execute if score #lv opt matches 2..3 run scoreboard players remove #parW2 tmp 1
execute if score #lv opt matches 2..3 run scoreboard players remove #parW1 tmp 1
execute if score #lv opt matches 2..3 run scoreboard players remove #dgPW tmp 1
execute if score #lv opt matches 2..3 run scoreboard players remove #dgLW tmp 1
# 간고등어: 창이 모두 1틱씩 넓다(사용자 12-26: 「패링 닷지 판정 1틱 더 여유로움」)
execute if score #lv opt matches 4 run scoreboard players add #parW3 tmp 1
execute if score #lv opt matches 4 run scoreboard players add #parW2 tmp 1
execute if score #lv opt matches 4 run scoreboard players add #parW1 tmp 1
execute if score #lv opt matches 4 run scoreboard players add #dgPW tmp 1
execute if score #lv opt matches 4 run scoreboard players add #dgLW tmp 1
# 쉬움과 간고등어에만: 패링할 수 있는 타격 7틱 전의 소리(boss/scarlet/fx/snd/parry_cue). 금빛 별은 어디에나 있다
scoreboard players set #cue opt 0
execute if score #lv opt matches 0 run scoreboard players set #cue opt 1
execute if score #lv opt matches 4 run scoreboard players set #cue opt 1
# 극한: 보스의 공격 패턴이 보통보다 다시 10 % 빠르다(1.1 × 1.1 = 1.21; 사용자 12-26: 「극한은 보통 기준 +10%」)
execute if score #lv opt matches 3 run scoreboard players set #qk opt 21
# 그만큼 두 타의 사이도 짧다(가장 짧은 곳이 7틱): 패링의 쿨타임도 7틱이다
execute if score #lv opt matches 3 run scoreboard players set #parGap tmp 7
