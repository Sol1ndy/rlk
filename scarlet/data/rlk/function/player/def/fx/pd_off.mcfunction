# 퍼펙트 닷지의 모습을 모두 거둔다 (player/def/beat/end: 제 시간 · 다음 박자 · 사망 · 연출 · /reload · 제거). 몇 번 불러도 같다. 몸의 진홍은 같은 곳에서
# char/motion/beat/off 가 거둔다. 새 퍼펙트 닷지면 같은 틱에 fx/pd_on 이 다른 이름의 효과를 걸어 화면이 한 번도 밝아지지 않는다(view/post/pdodge)
execute unless score #pdOn cb matches 1 run return 0
scoreboard players set #pdOn cb 0
kill @e[type=minecraft:item_display,tag=rlk_cb_pd]
execute as @a[tag=player] run function rlk:view/post/pdodge_off
