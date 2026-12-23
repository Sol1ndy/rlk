# 플레이어의 실드 브레이커(@s = 몸; core/fight · bal_tick): 필살기가 차는 게이지에서 #sks 칸을 깎는다. 0 아래로는 내려가지 않는다. 싸움(1 · 2페이즈)
# 에서만: 연참의 다섯 칸은 퍼펙트 패링으로만 깎인다(그때 홍련은 무적이라 스킬이 들어가지도 않는다).
scoreboard players operation #t5 hr = #sks hr
scoreboard players set #sks hr 0
execute unless score #ph hr matches 1 unless score #ph hr matches 7 run return 0
execute if score #gau hr matches ..0 run return 0
scoreboard players operation #t5 hr *= #c10 hr
scoreboard players operation #gau hr -= #t5 hr
execute if score #gau hr matches ..-1 run scoreboard players set #gau hr 0
execute at @s positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/pip_break
execute at @s run function rlk:boss/scarlet/fx/snd/pip_break
