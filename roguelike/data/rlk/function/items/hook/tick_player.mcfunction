# 플레이어별 매 틱 아이템 처리 (@s = 플레이어, player/tick). 타이머/변신/스택 사이드바
# 깨어 있으면(#itAw itv >= 1: 아이템 타이머 · 예약이 하나라도 돌고 있음, 인벤토리 · 강화가 방금 바뀜) 예전 그대로의 전체 처리 items/hook/tick_full.
# 쉬는 틱에는 tick_full 의 줄 가운데 타이머와 상관없이 할 일이 있을 수 있는 것만 같은 순서로 한다(아래 줄은 모두 tick_full 에도 있다):
# 가진 아이템의 사이드바 · 눈 · 호리병 · 화무십일홍, 리셋 뒤의 중력 정리, 달 반응 피해 보너스(각인 만월). 나머지 줄은 #itAw 가 0 이면 할 일이 없다
execute if score #itAw itv matches 1.. run return run function rlk:items/hook/tick_full
# 생명줄: 실이 감긴 적이 있으면 전체 처리(닷지가 끝나면 그 틱에 피해 → 다른 아이템의 타이머가 같은 틱에 돈다)
execute if score @s it_lifeline matches 1.. if entity @e[tag=rlk_llm,limit=1] run return run function rlk:items/hook/tick_full
execute if score @s it_demonomicon matches 1.. run function rlk:items/proc/demono_side
execute if score @s it_forbidden_book matches 1.. run function rlk:items/proc/forb_side
execute if score @s it_sealed_sword matches 1.. run function rlk:items/proc/sealed_side
execute if score @s it_stormy_eye matches 1.. at @e[tag=rlk_body,limit=1] run function rlk:items/proc/eye_follow
execute if score @s it_ember_oath matches 1.. run function rlk:items/proc/oath_side
execute if score @s it_night_stars matches 1.. run function rlk:items/proc/night_side
execute if score @s it_life_gourd matches 1.. run function rlk:items/proc/gourd_tick
execute if score #cgRipT itv matches 0 run function rlk:items/proc/cg_rip_end
scoreboard players set #lnBuff itv 0
execute if score fullmoon engN matches 2.. run scoreboard players operation #lnBuff itv += #fmDmg tmp
execute if score @s it_sword_hwamu matches 1.. run function rlk:items/proc/hw_tick
execute unless score @s it_sword_hwamu matches 1.. if score #hwOn itv matches 1 run function rlk:items/proc/hw_clear
