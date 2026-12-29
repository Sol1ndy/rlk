# 스킬 중에 누른 닷지는 기억했다가 풀리는 틱에 나간다(player/def/dodge_buf). 넉다운 중에는 받지 않는다
execute if score @s pmMoveLock matches 1 if score #id sk matches 1.. run scoreboard players operation @s dgBuf = #dgBufT tmp
execute if score @s pmMoveLock matches 1 run return 0
# 닷지 발동 시도 (@s = 플레이어, at @s; 닷지 키 = player/def/key_dodge). round W(사용자: 「기존의 '대쉬'는 없어지는거야. 스텔라블레이드의 닷지로
# 완전히 전환」): 긴 대쉬(3칸 / 3틱)는 없다. 닷지 = 원작의 닷지 한 벌(tools/dev/plan/combat/wp_progress.md 에 잰 값) —
#   일반 닷지   방향키 없이: 제자리에서 몸을 비트는 회피(시선 쪽으로 0.4칸 / 3틱, #dgMv cb 1). 방향키를 누른 채: 그 방향으로 낮게
#               내딛는 한 걸음(1.6칸 / 5틱, #dgMv cb 3; player/dash_dir). 그 닷지가 공격을 피하면(퍼펙트 · 넓은 닷지) 그 순간 누르고
#               있는 쪽으로(누른 키가 없으면 공격한 적에게서 똑바로 뒤로) 피하는 걸음이 된다(1.62칸: 퍼펙트 닷지 13틱 #dgMv cb 5, 넓은 닷지 4틱 #dgMv cb 4; player/dodge/way · away)
#   퍼펙트 닷지 어느 동작이든 누른 지 #dgPW 틱 안에 맞을 공격을 피함(player/def/judge → 박자 player/def/beat/start_d: 느린 화면 속에서 같은 1.62칸을
#               13틱에 걸쳐 넘는다, #dgMv cb 5)
# 충전 없이 재사용 대기 #dashCoolT 틱(아무것도 피하지 못한 닷지 10틱; 공격을 피하면 player/def/dg_refund 가 #dashCoolHitT 6틱이 되게
# 돌려줌). 재사용 대기 중의 누름은 닷지가 되지 않는다(도장 · 창 · 이동 없음; player/dash_fail 의 둔탁한 소리뿐. round Y, 사용자 11-30 「더블 닷지는 없애」:
# round W 의 두 번째 누름 — 공중 옆돌기 — 은 없다).
# 이 시도의 시각(#dgTry cb)과 바로 앞 시도부터의 틱 수(#dgTryD cb): 잇달아 두드린 키의 실패 소리를 가린다(player/dash_fail)
execute store result score #t cb run time query gametime
scoreboard players operation #dgTryD cb = #t cb
scoreboard players operation #dgTryD cb -= #dgTry cb
scoreboard players operation #dgTry cb = #t cb
# 방금 나간 닷지에 이어 한 번 더 두드린 것은 닷지가 되지도, 기억되지도 않는다: 그 닷지를 누른 지 네 틱 안, 퍼펙트 닷지면 느린 화면 속에서 몸을 넘기는 동안(박자의 12틱까지;
# 재사용 대기가 그 안에 끝나도 같다). 그러지 않으면 공중에서 닷지가 한 번 더 나가고, 그 재사용 대기 때문에 다음 공격에 맞춰 누른 닷지가 늦는다.
# 키가 온 틱으로 본다: #dkL cb = 되풀이인지 가리느라 기다린 틱(player/def/key_wait)
scoreboard players operation #t cb = #now cb
scoreboard players operation #t cb -= @s dgAt
scoreboard players operation #t cb -= #dkL cb
execute if score #t cb matches ..4 run return run function rlk:player/dash_fail
scoreboard players operation #t cb = #btA cb
scoreboard players operation #t cb -= #dkL cb
execute if score #btK cb matches 2 if score #t cb matches ..12 run return run function rlk:player/dash_fail
# 재사용 대기가 #dgBufIn 틱 안으로 남았으면 그 누름을 기억했다가 끝나는 틱에 닷지(선입력; player/def/dodge_buf). 더 남았으면 실패
execute if score @s dashCool matches 1.. if score @s dashCool <= #dgBufIn tmp run return run scoreboard players operation @s dgBuf = #dgBufT tmp
execute if score @s dashCool matches 1.. run return run function rlk:player/dash_fail
scoreboard players operation @s dashCool = #dashCoolT tmp
scoreboard players set #dgMv cb 1
function rlk:player/dash_go
