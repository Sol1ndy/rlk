# 한 번의 타격 (@s = 베는 적, at @s; flow/tr/ch, 시계 flTk 2 ~ 20. 1 은 flow/tr/go): 2 ~ 9 고개를 젖히며 0.8칸 물러난다(5 · 9 오른어깨 위의 작은 빛) · 13 그 자리에서 흰 · 금빛 패링 신호(맞기 7틱 전) ·
# 16 ~ 19 물러난 만큼 뛰어들며 17 휘두른다 · 20 닿는다(flow/tr/hit). 첫 움직임부터 닿기까지 18틱(텔레그래프 규칙 12틱 이상). 적은 아바타의 등 뒤에서 보이므로 알리는 것은 모두 아바타의 머리보다
# 높거나 온몸이 움직이는 것이다. 13틱까지는 몸 쪽으로 돈다. 평타에 맞아도 끊기지 않는다(베타 · 버스트 스킬이 끊는다: mob/sk_cancel)
scoreboard players add @s flTk 1
execute if score @s flTk matches ..13 facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ -25
execute if score @s flTk matches 2..9 at @s rotated ~ 0 if block ^ ^0.1 ^-0.5 #rlk:dash_pass if block ^ ^1.6 ^-0.5 #rlk:dash_pass run tp @s ^ ^ ^-0.1
execute if score @s flTk matches 16..19 unless entity @e[tag=rlk_body,distance=..1.9,limit=1] at @s rotated ~ 0 if block ^ ^0.1 ^0.6 #rlk:dash_pass if block ^ ^1.6 ^0.6 #rlk:dash_pass run tp @s ^ ^ ^0.2 ~ 15
execute if score @s flTk matches 5 run function rlk:flow/tr/tell
execute if score @s flTk matches 9 run function rlk:flow/tr/tell
execute if score @s flTk matches 13 run function rlk:flow/tr/cue
execute if score @s flTk matches 17 run swing @s mainhand whack 6
execute if score @s flTk matches 20.. run function rlk:flow/tr/hit
